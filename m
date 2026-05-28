From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redistimeseries: init at 8.10.1
Date: Thu, 28 May 2026 14:26:09 +0000
Message-ID: <525226.patch.50685831c8e6@nixpkgs.nixlore.dev>
In-Reply-To: <525226@nixpkgs.nixlore.dev>
References: <525226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525226/commits/50685831c8e64c0446ecd7e0ab4a2749f5507f51
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redistimeseries/package.nix | 95 +++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/re/redistimeseries/package.nix

diff --git a/pkgs/by-name/re/redistimeseries/package.nix b/pkgs/by-name/re/redistimeseries/package.nix
new file mode 100644
index 000000000000..1e679ff71caa
--- /dev/null
+++ b/pkgs/by-name/re/redistimeseries/package.nix
@@ -0,0 +1,95 @@
+{
+  autoconf,
+  automake,
+  cmake,
+  fetchFromGitHub,
+  glibtool,
+  jq,
+  lib,
+  libtool,
+  nix-update-script,
+  openssl,
+  python3,
+  redis,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "redistimeseries";
+  version = "8.10.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "RedisTimeSeries";
+    repo = "RedisTimeSeries";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-YdlhyapXlOeakaOV2adsCQ0xVMEYA5f738CXzF9HdwA=";
+  };
+
+  # Check for python3 provided by nixpkgs.
+  postPatch = ''
+    substituteInPlace deps/readies/mk/main \
+      --replace-fail '$(READIES)/bin/$(MK.getpy)' '${lib.getExe python3}'
+  '';
+
+  makeFlags = [
+    # Force building shared libray
+    "SO_LD_FLAGS=-shared"
+    # Some modules require an extra platform mapping.
+    # https://github.com/redis/redis/blob/65401042dc6105eac649dfc3b52eadb3fbb852a2/modules/common.mk#L8-L12
+    "ARCH=${
+      with stdenv.hostPlatform;
+      if isAarch64 then
+        "arm64v8"
+      else if (isx86 || isi686) then
+        "x64"
+      else
+        throw "Unsupported sytem: ${system}"
+    }"
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    cmake
+    jq
+    libtool
+    python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ glibtool ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp bin/*/*.so $out/lib
+
+    runHook postInstall
+  '';
+
+  # Try to keep redis modules in sync with the version of redis.
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=${redis.version}" ];
+  };
+
+  meta = {
+    # Currently only supports 64bit platforms.
+    # https://github.com/RedisTimeSeries/RedisTimeSeries/blob/b0ecf8a8cbb903cd227ce61db46735f01486a3b9/Makefile#L35-L37
+    badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
+    description = "Time Series data structure for Redis";
+    license = lib.licenses.agpl3Only;
+    platforms =
+      lib.intersectLists lib.platforms.linux (lib.platforms.x86_64 ++ lib.platforms.aarch64)
+      ++ lib.platforms.darwin;
+    teams = [ lib.teams.redis ];
+  };
+})
