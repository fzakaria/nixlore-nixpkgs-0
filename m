From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] turnstone: init at 1.6.8
Date: Wed, 17 Jun 2026 10:04:14 +0000
Message-ID: <532604.patch.26286c30a737@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/26286c30a7374722db5a1b7bc99221ba593bb8bd
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turnstone/package.nix | 69 +++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/tu/turnstone/package.nix

diff --git a/pkgs/by-name/tu/turnstone/package.nix b/pkgs/by-name/tu/turnstone/package.nix
new file mode 100644
index 000000000000..abbb7d80143d
--- /dev/null
+++ b/pkgs/by-name/tu/turnstone/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "turnstone";
+  version = "1.6.8";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1axaic8053xh1a0fya0y24f8knrwxx2lz6pnqk570cb071pcr4dm";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    pythonRelaxDepsHook
+    hatchling
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling>=1.29" "hatchling>=1.28"
+  '';
+
+  pythonRelaxDeps = [
+    "anthropic"
+    "cryptography"
+    "mcp"
+    "openai"
+    "starlette"
+  ];
+
+  dependencies = with python3Packages; [
+    alembic
+    anthropic
+    bcrypt
+    croniter
+    cryptography
+    httpx
+    httpx-sse
+    lacme
+    mcp
+    openai
+    pillow
+    psycopg
+    pydantic
+    pydantic-settings
+    pyjwt
+    pypdfium2
+    python-frontmatter
+    sqlalchemy
+    sse-starlette
+    starlette
+    structlog
+    uvicorn
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Self-hosted AI orchestration platform with tool use and agent routing";
+    homepage = "https://github.com/turnstonelabs/turnstone";
+    license = lib.licenses.asl20;
+    mainProgram = "turnstone-server";
+    maintainers = [ ];
+  };
+}
