From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tweetxvault: init at 0.2.5
Date: Tue, 07 Jul 2026 03:30:25 +0000
Message-ID: <539135.patch.dd4fa8062cb4@nixpkgs.nixlore.dev>
In-Reply-To: <539135@nixpkgs.nixlore.dev>
References: <539135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539135/commits/dd4fa8062cb4b2b56400e1eb8c44d163fb910370
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/tw/tweetxvault/package.nix | 83 +++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/tw/tweetxvault/package.nix

diff --git a/pkgs/by-name/tw/tweetxvault/package.nix b/pkgs/by-name/tw/tweetxvault/package.nix
new file mode 100644
index 000000000000..110b7af0001a
--- /dev/null
+++ b/pkgs/by-name/tw/tweetxvault/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tweetxvault";
+  version = "0.2.5";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lhl";
+    repo = "tweetxvault";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YLWVGdggJn8ZyiDCZsNPVhal2+8UL0B8GbdYL8IxFO0=";
+  };
+
+  # lancedb >= 0.40 treats null vectors as bad by default; rows are written
+  # with a null `embedding` until embeddings are generated.
+  postPatch = ''
+    substituteInPlace tweetxvault/storage/backend.py \
+      --replace-fail '.execute(payload)' '.execute(payload, on_bad_vectors="null")'
+  '';
+
+  build-system = [ python3Packages.hatchling ];
+
+  pythonRelaxDeps = [
+    "platformdirs"
+    "rich"
+    "pyarrow"
+    "huggingface-hub"
+  ];
+
+  dependencies = with python3Packages; [
+    browser-cookie3
+    httpx
+    lancedb
+    loguru
+    numpy
+    platformdirs
+    pyarrow
+    pydantic
+    rich
+    tqdm
+    typer
+  ];
+
+  optional-dependencies = {
+    embed = with python3Packages; [
+      huggingface-hub
+      onnxruntime
+      tokenizers
+    ];
+  };
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      versionCheckHook
+      pytestCheckHook
+      pytest-asyncio
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.embed;
+
+  disabledTests = [
+    # rich wraps --help output at 80 columns, splitting the asserted phrase
+    "test_import_x_archive_help_describes_sample_limit"
+  ];
+
+  pythonImportsCheck = [ "tweetxvault" ];
+
+  meta = {
+    description = "Archive X (Twitter) bookmarks, likes, authored tweets, and official X exports locally";
+    homepage = "https://github.com/lhl/tweetxvault";
+    changelog = "https://github.com/lhl/tweetxvault/blob/main/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "tweetxvault";
+    maintainers = with lib.maintainers; [ io12 ];
+  };
+})
