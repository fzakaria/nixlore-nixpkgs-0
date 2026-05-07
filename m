From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell-gpt: 1.4.5 -> 1.5.1
Date: Thu, 07 May 2026 14:23:19 +0000
Message-ID: <517702.patch.12a893878e06@nixpkgs.nixlore.dev>
In-Reply-To: <517702@nixpkgs.nixlore.dev>
References: <517702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517702/commits/12a893878e0677334c629b521a366c4b65c295cd
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TheR1D/shell_gpt/compare/1.4.5...1.5.1

Changelog: https://github.com/TheR1D/shell_gpt/releases/tag/1.5.1
Signed-off-by: Dan Xin <davinci42.cn@gmail.com>
---
 pkgs/by-name/sh/shell-gpt/package.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sh/shell-gpt/package.nix b/pkgs/by-name/sh/shell-gpt/package.nix
index 1c5ee5f42467..d52ce4b90b15 100644
--- a/pkgs/by-name/sh/shell-gpt/package.nix
+++ b/pkgs/by-name/sh/shell-gpt/package.nix
@@ -6,44 +6,35 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "shell-gpt";
-  version = "1.4.5";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TheR1D";
     repo = "shell_gpt";
     tag = finalAttrs.version;
-    hash = "sha256-e0zKlbt508psiV1ryuE/JV0rWM/XZDhMChqReGHefig=";
+    hash = "sha256-ZfccaWu/MEY+U+Q8W5N/jcpx7Mv9gRytxjX5qGkMWWk=";
   };
 
   pythonRelaxDeps = [
-    "requests"
     "rich"
     "distro"
     "typer"
-    "instructor"
-    "jinja2"
     "openai"
+    "prompt-toolkit"
   ];
 
   build-system = with python3.pkgs; [ hatchling ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    jinja2
-    requests
-    click
+  dependencies = with python3.pkgs; [
     distro
-    instructor
     litellm
     openai
+    prompt-toolkit
     rich
     typer
   ];
 
-  buildInputs = with python3.pkgs; [
-    litellm
-  ];
-
   # Tests want to read the OpenAI API key from stdin
   doCheck = false;
 
