From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Tue, 19 Aug 2025 13:15:49 +0000
Message-ID: <434721.c3200730529@nixpkgs.nixlore.dev>
In-Reply-To: <434721@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#issuecomment-3200730529
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I had a quick look at the install-onlyoffice.sh script and it looks like there's two problems:
- our `onlyoffice_versions` in cryptpad/package.nix has an out of date v7 commit, and v8 is missing... But the problem is they used a new download location for these two recent versions, so we'll need to add a new way of fetching/extracting onlyoffice and differentiate between old and new like them
- their install_version() script inconditionally checks for curl, even in check mode -- they actually didn't implement the $CHECK check at all for their new install_version so we'll need to add that and potentially send upstream :/
- (while it's not a bug the install script has something like this for all but the latest version, we probably ought to try to do that if possible:
```
rm -rvf "$oo_dir/${oo.rev}/web-apps/apps/*/main/resources/help"
rm -rvf "$oo_dir/${oo.rev}/dictionaries"
```
)

I haven't actually tried to fix it yet, so since you offered I'll leave it up to you :) Please say if you need help
