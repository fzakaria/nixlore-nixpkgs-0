From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/scripts/kde: don't refetch source unnecessarily
Date: Thu, 05 Nov 2026 16:25:35 +0000
Message-ID: <583676.patch.1bf6b8dfee25@nixpkgs.nixlore.dev>
In-Reply-To: <583676@nixpkgs.nixlore.dev>
References: <583676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583676/commits/1bf6b8dfee25e48a0c2019df746064e35d79dc87
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/kde/generate-sources.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/kde/generate-sources.py b/maintainers/scripts/kde/generate-sources.py
index 4d37cd8d614d..7864aade8f08 100755
--- a/maintainers/scripts/kde/generate-sources.py
+++ b/maintainers/scripts/kde/generate-sources.py
@@ -165,6 +165,7 @@ def main(pkgset: str, version: str, nixpkgs: pathlib.Path, sources_url: str | No
             f"kdePackages.{project_name}",
             "--version",
             "skip",
+            "--no-src",
             "--override-filename",
             pkg_file
         ])
