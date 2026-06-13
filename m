From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logsonic: init at 1.4.0
Date: Sat, 13 Jun 2026 12:57:02 +0000
Message-ID: <526824.rc3407983048@nixpkgs.nixlore.dev>
In-Reply-To: <526824@nixpkgs.nixlore.dev>
References: <526824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526824#discussion_r3407983048
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logsonic/update.sh b/pkgs/by-name/lo/logsonic/update.sh

I *think* you could replace this custom update script with `nix-update-script` if you:
- Inline the hashes instead of writing them seperately in `source.nix`
- Invoke `nix-update` with `--custom-dep` ([example](https://github.com/NixOS/nixpkgs/blob/3a663bc9f69c212a3ef228bff5c57c01016013d0/pkgs/by-name/gi/github-desktop/package.nix#L191))
