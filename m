From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos-render-doc: add table to testing sample
Date: Tue, 11 Aug 2026 21:17:33 +0000
Message-ID: <551636.patch.ba55a2d9dbdd@nixpkgs.nixlore.dev>
In-Reply-To: <551636@nixpkgs.nixlore.dev>
References: <551636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551636/commits/ba55a2d9dbdd179577c2e7ba6882875f6ebafe03
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-render-docs/src/tests/sample_md.py  |  4 ++++
 .../src/tests/test_asciidoc.py                |  8 ++++++++
 .../src/tests/test_commonmark.py              | 17 +++++++++++++++-
 .../nixos-render-docs/src/tests/test_html.py  | 20 +++++++++++++++++++
 .../src/tests/test_manpage.py                 |  9 +++++++++
 5 files changed, 57 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_md.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_md.py
index af34aecf3e6e..5e4df7a2f339 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_md.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/sample_md.py
@@ -65,4 +65,8 @@ deflist
 
 more stuff in same deflist
 : foo
+
+| this | is    |
+|------|-------|
+| a    | table |
 """
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_asciidoc.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_asciidoc.py
index 61da638ae99d..1651e9b3d4f7 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_asciidoc.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_asciidoc.py
@@ -266,4 +266,12 @@ text
 
 
 more stuff in same deflist:: {empty}foo
+
+
+[cols="<,<",options="header"]
+|===
+| this | is
+
+| a | table
+|===
 """
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_commonmark.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_commonmark.py
index 17379621b4fe..2f9088e275e2 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_commonmark.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_commonmark.py
@@ -220,7 +220,22 @@ some nested anchors
 
  - *‌more stuff in same deflist‌*
    
-   foo""".replace(' ', ' ')
+   foo
+<table>
+<thead>
+<tr>
+<th>this</th>
+<th>is</th>
+</tr>
+</thead>
+<tbody>
+<tr>
+<td>a</td>
+<td>table</td>
+</tr>
+</tbody>
+</table>
+""".replace(' ', ' ')
 
 def test_images() -> None:
     c = Converter({})
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_html.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_html.py
index 611a9a826ac6..20cddb657276 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_html.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_html.py
@@ -269,4 +269,24 @@ def test_full() -> None:
            <p>foo</p>
           </dd>
          </dl>
+        </div>
+        <div class="informaltable">
+          <table class="informaltable" border="1">
+            <colgroup>
+              <col align="left" />
+              <col align="left" />
+            </colgroup>
+            <thead>
+              <tr>
+                <th align="left">this</th>
+                <th align="left">is</th>
+              </tr>
+            </thead>
+            <tbody>
+              <tr>
+                <td align="left">a</td>
+                <td align="left">table</td>
+              </tr>
+            </tbody>
+          </table>
         </div>""")
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manpage.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manpage.py
index 9be337362128..220d8943ae6e 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manpage.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manpage.py
@@ -312,4 +312,13 @@ more stuff in same deflist
 .RS 4
 foo
 .RE
+.RE
+.RS 4
+.TS
+allbox;
+lb lb
+l l .
+this\tis
+a\ttable
+.TE
 .RE"""
