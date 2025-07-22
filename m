From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-ls: 1.1.1 -> 1.1.2
Date: Tue, 22 Jul 2025 20:45:37 +0000
Message-ID: <425907.c3104778046@nixpkgs.nixlore.dev>
In-Reply-To: <425907@nixpkgs.nixlore.dev>
References: <425907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425907#issuecomment-3104778046
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff '--color=auto' -Naur /nix/store/66ivp2qqyngh4kfcba8mb28807mhjyyp-source/.github/workflows/homebrew-sync.yaml /nix/store/y5lxxhcwd235mafx3ykfmyrn303xhq38-source/.github/workflows/homebrew-sync.yaml
--- /nix/store/66ivp2qqyngh4kfcba8mb28807mhjyyp-source/.github/workflows/homebrew-sync.yaml     1969-12-31 19:00:00.000000000 -0500
+++ /nix/store/y5lxxhcwd235mafx3ykfmyrn303xhq38-source/.github/workflows/homebrew-sync.yaml     1969-12-31 19:00:01.000000000 -0500
@@ -0,0 +1,26 @@
+name: Homebrew Tap Sync
+
+on:
+  push:
+    tags:
+      - '*'
+
+jobs:
+  sync-homebrew-tap:
+    runs-on: ubuntu-latest
+
+    steps:
+      - name: Checkout code
+        uses: actions/checkout@v4
+
+      - name: Homebrew tap version sync
+        uses: peter-evans/repository-dispatch@v3
+        with:
+          token: ${{ secrets.HOMEBREW_SYNC_REPO_PAT }}
+          repository: alesbrelih/homebrew-gitlab-ci-ls
+          event-type: version-update
+          client-payload: |
+            {
+              "version": "${{ github.ref_name }}",
+              "source_repo": "${{ github.repository }}"
+            }
diff '--color=auto' -Naur /nix/store/66ivp2qqyngh4kfcba8mb28807mhjyyp-source/.github/workflows/release.yaml /nix/store/y5lxxhcwd235mafx3ykfmyrn303xhq38-source/.github/workflows/release.yaml
--- /nix/store/66ivp2qqyngh4kfcba8mb28807mhjyyp-source/.github/workflows/release.yaml   1969-12-31 19:00:01.000000000 -0500
+++ /nix/store/y5lxxhcwd235mafx3ykfmyrn303xhq38-source/.github/workflows/release.yaml   1969-12-31 19:00:01.000000000 -0500
@@ -166,15 +166,3 @@
           GITHUB_TOKEN: ${{ secrets.PAT }}
           CARGO_REGISTRY_TOKEN: ${{ secrets.CARGO_REGISTRY_TOKEN }}
           DEBUG: semantic-release:*
-
-      - name: Homebrew tap version sync
-        uses: peter-evans/repository-dispatch@v3
-        with:
-          token: ${{ secrets.HOMEBREW_SYNC_REPO_PAT }}
-          repository: alesbrelih/homebrew-gitlab-ci-ls
-          event-type: version-update
-          client-payload: |
-            {
-              "version": "${{ github.event.release.tag_name }}",
-              "source_repo": "${{ github.repository }}"
-            }
```
