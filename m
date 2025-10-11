From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khoj: drop
Date: Sat, 11 Oct 2025 04:18:43 +0000
Message-ID: <450894.patch.26512729f6d7@nixpkgs.nixlore.dev>
In-Reply-To: <450894@nixpkgs.nixlore.dev>
References: <450894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450894/commits/26512729f6d7484b4442c474f1434d3fa12b1ff6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 pkgs/by-name/kh/khoj/package.nix | 145 -------------------------------
 pkgs/top-level/aliases.nix       |   1 +
 2 files changed, 1 insertion(+), 145 deletions(-)
 delete mode 100644 pkgs/by-name/kh/khoj/package.nix

diff --git a/pkgs/by-name/kh/khoj/package.nix b/pkgs/by-name/kh/khoj/package.nix
deleted file mode 100644
index ec9e03b13835..000000000000
--- a/pkgs/by-name/kh/khoj/package.nix
+++ /dev/null
@@ -1,145 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  postgresql,
-  postgresqlTestHook,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "khoj";
-  version = "1.0.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "debanjum";
-    repo = "khoj";
-    tag = version;
-    hash = "sha256-lvOeYTrvW5MfhuJ3lj9n9TRlvpRwVP2vFeaEeJdqIec=";
-  };
-
-  env = {
-    DJANGO_SETTINGS_MODULE = "khoj.app.settings";
-    postgresqlEnableTCP = 1;
-  };
-
-  nativeBuildInputs = with python3.pkgs; [
-    hatch-vcs
-    hatchling
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    aiohttp
-    anyio
-    authlib
-    beautifulsoup4
-    dateparser
-    defusedxml
-    django
-    fastapi
-    google-auth
-    # gpt4all
-    gunicorn
-    httpx
-    itsdangerous
-    jinja2
-    langchain
-    lxml
-    openai
-    openai-whisper
-    pgvector
-    pillow
-    psycopg2
-    pydantic
-    pymupdf
-    python-multipart
-    pyyaml
-    # rapidocr-onnxruntime
-    requests
-    rich
-    schedule
-    sentence-transformers
-    stripe
-    tenacity
-    tiktoken
-    torch
-    transformers
-    tzdata
-    uvicorn
-  ];
-
-  nativeCheckInputs =
-    with python3.pkgs;
-    [
-      freezegun
-      factory-boy
-      pytest-xdist
-      trio
-      psutil
-      pytest-django
-      pytestCheckHook
-    ]
-    ++ [
-      (postgresql.withPackages (p: with p; [ pgvector ]))
-      postgresqlTestHook
-    ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  pythonImportsCheck = [
-    "khoj"
-  ];
-
-  disabledTests = [
-    # Tests require network access
-    "test_different_user_data_not_accessed"
-    "test_get_api_config_types"
-    "test_get_configured_types_via_api"
-    "test_image_metadata"
-    "test_image_search"
-    "test_image_search_by_filepath"
-    "test_image_search_query_truncated"
-    "test_index_update"
-    "test_index_update_with_no_auth_key"
-    "test_notes_search"
-    "test_notes_search_with_exclude_filter"
-    "test_notes_search_with_include_filter"
-    "test_parse_html_plaintext_file"
-    "test_regenerate_index_with_new_entry"
-    "test_regenerate_with_github_fails_without_pat"
-    "test_regenerate_with_invalid_content_type"
-    "test_regenerate_with_valid_content_type"
-    "test_search_for_user2_returns_empty"
-    "test_search_with_invalid_auth_key"
-    "test_search_with_invalid_content_type"
-    "test_search_with_no_auth_key"
-    "test_search_with_valid_content_type"
-    "test_text_index_same_if_content_unchanged"
-    "test_text_indexer_deletes_embedding_before_regenerate"
-    "test_text_search"
-    "test_text_search_setup_batch_processes"
-    "test_update_with_invalid_content_type"
-    "test_user_no_data_returns_empty"
-
-    # Tests require rapidocr-onnxruntime
-    "test_multi_page_pdf_to_jsonl"
-    "test_single_page_pdf_to_jsonl"
-    "test_ocr_page_pdf_to_jsonl"
-  ];
-
-  disabledTestPaths = [
-    # Tests require network access
-    "tests/test_conversation_utils.py"
-  ];
-
-  meta = {
-    description = "Natural Language Search Assistant for your Org-Mode and Markdown notes, Beancount transactions and Photos";
-    homepage = "https://github.com/debanjum/khoj";
-    changelog = "https://github.com/debanjum/khoj/releases/tag/${version}";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ dit7ya ];
-    broken = true; # last successful build 2024-01-10
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8880d26a6e64..618d8058503b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1295,6 +1295,7 @@ mapAliases {
   keyfinger = throw "keyfinder has been removed as it was abandoned upstream and did not build; consider using mixxx or keyfinder-cli"; # Addd 2024-08-25
   keysmith = throw "'keysmith' has been renamed to/replaced by 'libsForQt5.kdeGear.keysmith'"; # Converted to throw 2024-10-17
   kgx = gnome-console; # Added 2022-02-19
+  khoj = throw "khoj has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   kibana7 = throw "Kibana 7.x has been removed from nixpkgs as it depends on an end of life Node.js version and received no maintenance in time."; # Added 2023-10-30
   kibana = kibana7; # Added 2023-10-30
   kio-admin = makePlasma5Throw "kio-admin"; # Added 2023-03-18
