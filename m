From: "0x5t4l1n" <stalin.s@owasp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: fix wrapper arguments
Date: Sun, 18 Oct 2026 13:25:36 +0000
Message-ID: <575605.patch.30787727de37@nixpkgs.nixlore.dev>
In-Reply-To: <575605@nixpkgs.nixlore.dev>
References: <575605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575605/commits/30787727de37884bbd7566973cfa339487140799
X-GitHub-Login: 0x5t4l1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 256 +++++++++++++------------
 1 file changed, 131 insertions(+), 125 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index f8479f58d5e3..b28542c51953 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -63,6 +63,132 @@ let
       runHook postInstall
     '';
   };
+  # Runtime Python dependencies, hoisted to a let-binding so that makeWrapperArgs
+  # can reference them directly (finalAttrs does not expose package-level fields
+  # such as 'dependencies').
+  pyDeps = with python3Packages; [
+    accelerate
+    aiocache
+    aiodns
+    aiofiles
+    aiohttp
+    aiosqlite
+    alembic
+    anthropic
+    apscheduler
+    argon2-cffi
+    asgiref
+    async-timeout
+    authlib
+    azure-ai-documentintelligence
+    azure-identity
+    azure-storage-blob
+    bcrypt
+    beautifulsoup4
+    black
+    boto3
+    brotli
+    brotlicffi
+    chardet
+    chromadb
+    cryptography
+    datasets
+    ddgs
+    docx2txt
+    einops
+    fake-useragent
+    fastapi
+    faster-whisper
+    fpdf2
+    ftfy
+    google-api-python-client
+    google-auth-httplib2
+    google-auth-oauthlib
+    google-cloud-storage
+    google-genai
+    google-re2
+    googleapis-common-protos
+    hiredis
+    httpx
+    itsdangerous
+    joserfc
+    langchain
+    langchain-classic
+    langchain-community
+    langchain-text-splitters
+    ldap3
+    loguru
+    lxml
+    markdown
+    mcp
+    msoffcrypto-tool
+    nltk
+    onnxruntime
+    openai
+    opencv-python-headless
+    openpyxl
+    opensearch-py
+    opentelemetry-api
+    opentelemetry-exporter-otlp
+    opentelemetry-instrumentation
+    opentelemetry-instrumentation-aiohttp-client
+    opentelemetry-instrumentation-fastapi
+    opentelemetry-instrumentation-httpx
+    opentelemetry-instrumentation-logging
+    opentelemetry-instrumentation-redis
+    opentelemetry-instrumentation-requests
+    opentelemetry-instrumentation-sqlalchemy
+    opentelemetry-sdk
+    orjson
+    pandas
+    pillow
+    psutil
+    psycopg
+    pyarrow
+    pycrdt
+    pydantic
+    pydub
+    pyjwt
+    pymdown-extensions
+    pymysql
+    pyotp
+    pypandoc
+    pypdf
+    python-docx
+    python-dotenv
+    python-mimeparse
+    python-multipart
+    python-pptx
+    python-socketio
+    pytube
+    pytz
+    pyxlsb
+    qrcode
+    rank-bm25
+    rapidocr
+    redis
+    regex
+    requests
+    restrictedpython
+    sentence-transformers
+    sentencepiece
+    soundfile
+    sqlalchemy
+    starlette-compress
+    starsessions
+    tiktoken
+    transformers
+    uvicorn
+    validators
+    xlrd
+    youtube-transcript-api
+  ]
+  ++ (with python3Packages.httpx.optional-dependencies; brotli ++ cli ++ http2 ++ socks ++ zstd)
+  ++ python3Packages.uvicorn.optional-dependencies.standard
+  ++ python3Packages.psycopg.optional-dependencies.c
+  ++ python3Packages.pyjwt.optional-dependencies.crypto
+  ++ python3Packages.sqlalchemy.optional-dependencies.asyncio
+  ++ python3Packages.starsessions.optional-dependencies.redis;
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   inherit pname version src;
@@ -80,131 +206,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
 
-  dependencies =
-    with python3Packages;
-    [
-      accelerate
-      aiocache
-      aiodns
-      aiofiles
-      aiohttp
-      aiosqlite
-      alembic
-      anthropic
-      apscheduler
-      argon2-cffi
-      asgiref
-      async-timeout
-      authlib
-      azure-ai-documentintelligence
-      azure-identity
-      azure-storage-blob
-      bcrypt
-      beautifulsoup4
-      black
-      boto3
-      brotli
-      brotlicffi
-      chardet
-      chromadb
-      cryptography
-      datasets
-      ddgs
-      docx2txt
-      einops
-      fake-useragent
-      fastapi
-      faster-whisper
-      fpdf2
-      ftfy
-      google-api-python-client
-      google-auth-httplib2
-      google-auth-oauthlib
-      google-cloud-storage
-      google-genai
-      google-re2
-      googleapis-common-protos
-      hiredis
-      httpx
-      itsdangerous
-      joserfc
-      langchain
-      langchain-classic
-      langchain-community
-      langchain-text-splitters
-      ldap3
-      loguru
-      lxml
-      markdown
-      mcp
-      msoffcrypto-tool
-      nltk
-      onnxruntime
-      openai
-      opencv-python-headless
-      openpyxl
-      opensearch-py
-      opentelemetry-api
-      opentelemetry-exporter-otlp
-      opentelemetry-instrumentation
-      opentelemetry-instrumentation-aiohttp-client
-      opentelemetry-instrumentation-fastapi
-      opentelemetry-instrumentation-httpx
-      opentelemetry-instrumentation-logging
-      opentelemetry-instrumentation-redis
-      opentelemetry-instrumentation-requests
-      opentelemetry-instrumentation-sqlalchemy
-      opentelemetry-sdk
-      orjson
-      pandas
-      pillow
-      psutil
-      psycopg
-      pyarrow
-      pycrdt
-      pydantic
-      pydub
-      pyjwt
-      pymdown-extensions
-      pymysql
-      pyotp
-      pypandoc
-      pypdf
-      python-docx
-      python-dotenv
-      python-mimeparse
-      python-multipart
-      python-pptx
-      python-socketio
-      pytube
-      pytz
-      pyxlsb
-      qrcode
-      rank-bm25
-      rapidocr
-      redis
-      regex
-      requests
-      restrictedpython
-      sentence-transformers
-      sentencepiece
-      soundfile
-      sqlalchemy
-      starlette-compress
-      starsessions
-      tiktoken
-      transformers
-      uvicorn
-      validators
-      xlrd
-      youtube-transcript-api
-    ]
-    ++ (with httpx.optional-dependencies; brotli ++ cli ++ http2 ++ socks ++ zstd)
-    ++ uvicorn.optional-dependencies.standard
-    ++ psycopg.optional-dependencies.c
-    ++ pyjwt.optional-dependencies.crypto
-    ++ sqlalchemy.optional-dependencies.asyncio
-    ++ starsessions.optional-dependencies.redis;
+  dependencies = pyDeps;
 
   optional-dependencies = with python3Packages; {
     postgres = [
@@ -243,6 +245,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "--set"
     "FRONTEND_BUILD_DIR"
     "${frontend}/share/open-webui"
+    # Subprocesses spawned at runtime (e.g. RRULE parser) also need the Python path
+    "--set"
+    "PYTHONPATH"
+    "${python3Packages.makePythonPath pyDeps}"
   ];
 
   passthru = {
