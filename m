From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/45] fetchDenoDeps: document unexpected deno.lock purpose in readme
Date: Mon, 20 Oct 2025 16:53:05 +0000
Message-ID: <453904.patch.f6019035ee10@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/f6019035ee106080c2ba5d83c1b7a8f59d7121a8
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/readme.md | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
index 60fe9f379577..e4a9e8a300b0 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/readme.md
+++ b/pkgs/build-support/deno/fetch-deno-deps/readme.md
@@ -57,7 +57,16 @@ typescript 5.8.3
 
 ### `deno.lock`
 
-`deno.lock` version 5
+[The `deno.lock` file is seen by the deno maintainers as a security feature](
+https://docs.deno.com/runtime/fundamentals/modules/#integrity-checking-and-lock-files),
+and is mainly used for its the integrity hashes.
+It is not used as the source of truth for reproducibility.
+
+Instead, [deno uses the `./vendor` directory as the source of truth for reproducibility](
+https://docs.deno.com/runtime/fundamentals/modules/#minimum-supply-chain-baseline-(recommended)).
+
+Thankfully, it's still possible to use the `deno.lock` as source of truth for reproducibility.
+However, we can't use it for externally fetched type files (see [below](#type-files)).
 
 **Format**:
 
