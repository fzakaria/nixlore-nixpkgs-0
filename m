From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: recordbox
Date: Fri, 04 Sep 2026 15:03:34 +0000
Message-ID: <540999.c5542387542@nixpkgs.nixlore.dev>
In-Reply-To: <540999@nixpkgs.nixlore.dev>
References: <540999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540999#issuecomment-5542387542
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch can fix the build failure:

```patch
diff --git a/src/lyrics/edit_dialog.rs b/src/lyrics/edit_dialog.rs
index 318176d..3188c45 100644
--- a/src/lyrics/edit_dialog.rs
+++ b/src/lyrics/edit_dialog.rs
@@ -7,7 +7,7 @@ use crate::utils::settings;

 use super::TrackLyrics;

-enum LyricsSaveDestination {
+pub enum LyricsSaveDestination {
     Metadata,
     ExternalFile(bool, ExternalLyricsFilename),
 }
```

Can we apply the patch now? The upstream repository has not been active for several month. It's unlikely that the upstream will fix this in short term.
