From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.6.4 -> 2.8.2
Date: Tue, 17 Feb 2026 11:11:40 +0000
Message-ID: <490983.c3914053398@nixpkgs.nixlore.dev>
In-Reply-To: <490983@nixpkgs.nixlore.dev>
References: <490983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490983#issuecomment-3914053398
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried replacing it with nix-update-script together with the GitHub releases feature, but that has the same issue. I guess it shouldn't be too hard to sort the reply by version number though in the custom script. 

Yes, I think we should do that. Here's a possible implementation:

```diff
diff --git a/pkgs/by-name/n8/n8n/update.sh b/pkgs/by-name/n8/n8n/update.sh
index 4b1a8961cf22..00db1480c9bf 100755
--- a/pkgs/by-name/n8/n8n/update.sh
+++ b/pkgs/by-name/n8/n8n/update.sh
@@ -2,5 +2,5 @@
 #!nix-shell --pure -i bash -p bash curl jq nix-update cacert git
 set -euo pipefail
 
-new_version="$(curl -s "https://api.github.com/repos/n8n-io/n8n/releases/latest" | jq --raw-output '.tag_name | ltrimstr("n8n@")')"
+new_version="$(curl -s "https://api.github.com/repos/n8n-io/n8n/releases?per_page=20" | jq --raw-output 'map(select(.prerelease | not) | .tag_name) | sort | last | ltrimstr("n8n@")')"
 nix-update n8n --version "$new_version"
```

> That being said, you don't have to fear a potential downgrade, see [nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq](https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/):
> 
> > ### Version not newer
> > If Nix's `builtins.compareVersions` does not think the "new" version is newer, it will not update.

Thanks, that's good to know. I've seen some downgrade PRs a few months ago (not necessarily for n8n) but I can't find them. Also from the page you linked:

> sometimes updates go backward or accidentally use a dev version

But for `n8n`'s versioning it shouldn't be a problem with `compareVersions`.
