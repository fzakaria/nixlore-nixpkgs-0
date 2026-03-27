From: "demic" <59309595+demic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add documentation for fetcher `fetchMavenArtifact`
Date: Fri, 27 Mar 2026 14:23:05 +0000
Message-ID: <504117.patch.d676343f4562@nixpkgs.nixlore.dev>
In-Reply-To: <504117@nixpkgs.nixlore.dev>
References: <504117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504117/commits/d676343f456228cb028c293b99c379c1ca56913a
X-GitHub-Login: demic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/fetchers.chapter.md | 35 +++++++++++++++++++++++++++
 doc/redirects.json                    |  3 +++
 2 files changed, 38 insertions(+)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 9e5f553a990f..04f0c1d0fb71 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -1027,3 +1027,38 @@ fetchItchIo {
   upload = "13371354";
 }
 ```
+
+## `fetchMavenArtifact` {#fetchmavenartifact}
+
+`fetchMavenArtifact` is a fetcher for downloading artifacts from the [Maven project](https://maven.apache.org/). It accepts the following arguments:
+
+- `groupId`: The Maven group ID identifying the organization or project.
+- `artifactId`: The Maven artifact ID identifying the specific project.
+- `version`: The version of the Maven artifact to fetch.
+- `hash`: The hash of the downloaded artifact for verification.
+- `classifier` (optional): The Maven classifier to distinguish artifact variants.
+- `repos` (optional): Maven repositories to fetch the artifact from;
+- `url` (optional): URL pointing to the JAR file;
+- `urls` (optional): list of alternative URLs pointing to the JAR file;
+- `meta` (optional): the derivation's metadata.
+
+It also accepts any other argument that can be passed to `fetchurl`.
+
+Only one of `url` or `urls` can be specified.
+If neither `url` or `urls` is provided, `repos` defaults to the most common Maven repositories (see [here](../../pkgs/build-support/fetchmavenartifact/default.nix)).
+
+Once the artifact is fetched, the `.jar` file is stored in the derivation's output directory at `$out/share/java/{fileName}`, where `{fileName}` is the JAR filename.
+It can be accessed programmatically through the `passthru.jar` attribute.
+
+```nix
+{ fetchMavenArtifact }:
+
+fetchMavenArtifact {
+  groupId = "org.apache.httpcomponents";
+  artifactId = "httpclient";
+  version = "4.3.6";
+  classifier = "jdk11";
+  hash = "sha256-eYONnq73PU+FLGOkgIMMOi1LWQ8Ks66BWkiUY+RxQAQ=";
+}
+```
+
diff --git a/doc/redirects.json b/doc/redirects.json
index 5c3b47442084..88ddd898576c 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -122,6 +122,9 @@
   "ex-writeShellApplication": [
     "index.html#ex-writeShellApplication"
   ],
+  "fetchmavenartifact": [
+    "index.html#fetchmavenartifact"
+  ],
   "friction-graphics": [
     "index.html#friction-graphics"
   ],
