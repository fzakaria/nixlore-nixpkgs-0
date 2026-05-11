From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coopnet: init at 0-unstable-2025-11-12
Date: Mon, 11 May 2026 23:48:49 +0000
Message-ID: <519201.patch.8eb57af8225d@nixpkgs.nixlore.dev>
In-Reply-To: <519201@nixpkgs.nixlore.dev>
References: <519201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519201/commits/8eb57af8225d2021eba7ff118d6c1209d28c387e
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coopnet/Makefile            | 41 ++++++++++
 pkgs/by-name/co/coopnet/coopnet.pc          |  8 ++
 pkgs/by-name/co/coopnet/hash-override.patch | 24 ++++++
 pkgs/by-name/co/coopnet/package.nix         | 89 +++++++++++++++++++++
 4 files changed, 162 insertions(+)
 create mode 100644 pkgs/by-name/co/coopnet/Makefile
 create mode 100644 pkgs/by-name/co/coopnet/coopnet.pc
 create mode 100644 pkgs/by-name/co/coopnet/hash-override.patch
 create mode 100644 pkgs/by-name/co/coopnet/package.nix

diff --git a/pkgs/by-name/co/coopnet/Makefile b/pkgs/by-name/co/coopnet/Makefile
new file mode 100644
index 000000000000..49ebedd79bde
--- /dev/null
+++ b/pkgs/by-name/co/coopnet/Makefile
@@ -0,0 +1,41 @@
+ifndef LIB_EXT
+	$(error LIB_EXT must be set)
+endif
+
+CXXFLAGS += -Wall -Werror -Wno-unused-function -std=c++11 -DJUICE_STATIC -Icommon
+
+CXXFLAGS += $(shell pkg-config --cflags juice)
+LDFLAGS += $(shell pkg-config --libs juice)
+
+COMMON_SRC := $(wildcard common/*.cpp)
+COMMON_OBJ := $(patsubst common/%.cpp, bin/o/common/%.o, $(COMMON_SRC))
+
+CLIENT_SRC = $(wildcard client/*.cpp) $(COMMON_SRC)
+CLIENT_OBJ = $(patsubst %.cpp, bin/o/%.o, $(CLIENT_SRC))
+
+SERVER_SRC = $(wildcard server/*.cpp) $(wildcard server/extra/*.cpp) $(COMMON_SRC)
+SERVER_OBJ = $(patsubst %.cpp, bin/o/%.o, $(SERVER_SRC))
+
+default: build
+.PHONY: default
+
+bin/o/%.o: %.cpp
+	mkdir -p $(@D)
+	c++ $(CXXFLAGS) -c $< -o $@
+
+LINK_COMMAND = c++ $(CXXFLAGS) $(LDFLAGS) $(LDFLAGS) -o $@ $+
+
+bin/client: $(CLIENT_OBJ)
+	mkdir -p $(@D)
+	$(LINK_COMMAND)
+
+bin/server: $(SERVER_OBJ)
+	mkdir -p $(@D)
+	$(LINK_COMMAND)
+
+bin/lib/libcoopnet$(LIB_EXT): $(COMMON_OBJ)
+	mkdir -p $(@D)
+	$(LINK_COMMAND) -shared
+
+build: bin/client bin/server bin/lib/libcoopnet$(LIB_EXT)
+.PHONY: build
diff --git a/pkgs/by-name/co/coopnet/coopnet.pc b/pkgs/by-name/co/coopnet/coopnet.pc
new file mode 100644
index 000000000000..9ae844ca6589
--- /dev/null
+++ b/pkgs/by-name/co/coopnet/coopnet.pc
@@ -0,0 +1,8 @@
+libdir=@out@/lib
+includedir=@dev@/include
+
+Name: @pname@
+Description: @description@
+Version: @version@
+Cflags: -I${includedir}/coopnet
+Libs: -L${libdir} -lcoopnet
diff --git a/pkgs/by-name/co/coopnet/hash-override.patch b/pkgs/by-name/co/coopnet/hash-override.patch
new file mode 100644
index 000000000000..ab98beb90193
--- /dev/null
+++ b/pkgs/by-name/co/coopnet/hash-override.patch
@@ -0,0 +1,24 @@
+diff --git i/common/client.cpp w/common/client.cpp
+index 6f375b4..22fa23f 100644
+--- i/common/client.cpp
++++ w/common/client.cpp
+@@ -73,10 +73,18 @@ bool Client::Begin(std::string aHost, uint32_t aPort, std::string aName, uint64_
+ 
+     mConnection->Begin(nullptr);
+ 
++    std::size_t hash;
++    const char* hashOverride = std::getenv("COOPNET_OVERRIDE_HASH");
++    if (!hashOverride) {
++      hash = hashFile();
++    } else {
++      hash = static_cast<size_t>(std::stoull(hashOverride));
++    }
++
+     MPacketInfo({
+         .destId = aDestId,
+         .infoBits = SocketGetInfoBits(mConnection->mSocket),
+-        .hash = hashFile(),
++        .hash = hash,
+     }, { aName }).Send(*mConnection);
+ 
+     return true;
diff --git a/pkgs/by-name/co/coopnet/package.nix b/pkgs/by-name/co/coopnet/package.nix
new file mode 100644
index 000000000000..d17eb6d27687
--- /dev/null
+++ b/pkgs/by-name/co/coopnet/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libjuice,
+
+  withLogging ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coopnet";
+  version = "0-unstable-2025-11-12";
+
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "coop-deluxe";
+    repo = "coopnet";
+    rev = "9d9b3dd4e87dba2fa3ca542ae32b73f43df32b0e";
+    hash = "sha256-dWG4BZbnRyr4VDgR2pqpss6quELDN6RCwxlyBVOZxEs=";
+  };
+
+  patches = [
+    # this is needed to allow nix-built packages to connect to the coopnet server
+    ./hash-override.patch
+  ];
+
+  postPatch = ''
+    # remove vendored libjuice
+    rm -rf lib
+
+    # upstream makefile supports a fixed number of platforms, and does not play well with cross comp and such
+    rm Makefile
+    ln -s ${builtins.path { path = ./Makefile; }} Makefile
+  '';
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    [ ]
+    ++ lib.optional withLogging "-DLOGGING"
+    ++ lib.optional stdenv.hostPlatform.isDarwin "-DOSX_BUILD=1"
+  );
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libjuice ];
+
+  makeFlags = [
+    "LIB_EXT=${stdenv.hostPlatform.extensions.library}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/lib
+    mkdir -p $dev/include/coopnet
+    install -T bin/client $out/bin/coopnet-client
+    install -T bin/server $out/bin/coopnet-server
+    install bin/lib/* -t $out/lib
+    install common/libcoopnet.h -t $dev/include/coopnet
+
+    mkdir -p $dev/lib/pkgconfig
+    substitute ${builtins.path { path = ./coopnet.pc; }} $dev/lib/pkgconfig/coopnet.pc \
+      --subst-var out \
+      --subst-var dev \
+      --subst-var pname \
+      --subst-var version \
+      --subst-var-by description ${lib.escapeShellArg finalAttrs.meta.description}
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Library for multiplayer sm64coopdx games";
+    homepage = "https://github.com/coop-deluxe/coopnet";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    maintainers = [ lib.maintainers.shelvacu ];
+    platforms = lib.platforms.all;
+  };
+})
