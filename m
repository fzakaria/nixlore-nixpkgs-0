From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mediaflow-proxy: init at 2.4.4
Date: Thu, 05 Mar 2026 19:16:42 +0000
Message-ID: <496970.patch.4a21e09f1dbe@nixpkgs.nixlore.dev>
In-Reply-To: <496970@nixpkgs.nixlore.dev>
References: <496970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496970/commits/4a21e09f1dbe6f13d1c6549d0e385f7f58f5aa94
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediaflow-proxy/package.nix | 71 +++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/me/mediaflow-proxy/package.nix

diff --git a/pkgs/by-name/me/mediaflow-proxy/package.nix b/pkgs/by-name/me/mediaflow-proxy/package.nix
new file mode 100644
index 000000000000..a2b0f3457c9a
--- /dev/null
+++ b/pkgs/by-name/me/mediaflow-proxy/package.nix
@@ -0,0 +1,71 @@
+{
+  fetchFromGitHub,
+  lib,
+  nixosTests,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: rec {
+  pname = "mediaflow-proxy";
+  version = "2.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mhdzumair";
+    repo = "mediaflow-proxy";
+    tag = finalAttrs.version;
+    hash = "sha256-pY9VoHQ72NejZYmFnikjT+1LD2rzT+xKkqDEkSU2NEk=";
+  };
+
+  dontWrapPythonPrograms = true;
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    fastapi
+    aiohttp
+    aiohttp-socks
+    tenacity
+    xmltodict
+    pydantic-settings
+    gunicorn
+    pycryptodome
+    uvicorn
+    tqdm
+    aiofiles
+    beautifulsoup4
+    lxml
+    psutil
+    curl-cffi
+    telethon
+    cryptg
+    redis
+    av
+  ];
+
+  postInstall = ''
+    makeWrapper ${lib.getExe python3Packages.gunicorn} "''${!outputBin}"/bin/mediaflow-proxy \
+      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}:${python3Packages.makePythonPath dependencies}" \
+      --set-default MEDIAFLOW_PROXY_WORKERS 1 \
+      --set-default MEDIAFLOW_PROXY_WORKER_TIMEOUT 120 \
+      --set-default MEDIAFLOW_PROXY_HOST "[::1]" \
+      --set-default MEDIAFLOW_PROXY_PORT 8888 \
+      --add-flags "mediaflow_proxy.main:app -k uvicorn.workers.UvicornWorker \
+        -w \"\$MEDIAFLOW_PROXY_WORKERS\" \
+        -b \"\$MEDIAFLOW_PROXY_HOST:\$MEDIAFLOW_PROXY_PORT\" \
+        -t \"\$MEDIAFLOW_PROXY_WORKER_TIMEOUT\""
+  '';
+
+  passthru.tests = {
+    # smoke-test = nixosTests.mediaflow-proxy;
+  };
+
+  meta = {
+    description = "A high-performance proxy server for streaming media";
+    homepage = "https://github.com/mhdzumair/mediaflow-proxy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ diogotcorreia ];
+    mainProgram = "mediaflow-proxy";
+    platforms = lib.platforms.all;
+  };
+})
