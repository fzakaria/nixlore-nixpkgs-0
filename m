From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] zammad: 6.5.2 -> 7.0.0
Date: Mon, 09 Mar 2026 03:21:15 +0000
Message-ID: <497766.rc2902991891@nixpkgs.nixlore.dev>
In-Reply-To: <497766.patch.362a8b9c9799@nixpkgs.nixlore.dev>
References: <497766@nixpkgs.nixlore.dev> <497766.patch.362a8b9c9799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497766#discussion_r2902991891
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix

```suggestion
postPatch = ''
     sed -i -e "s|ruby '3.4.[0-9]\+'|ruby '${ruby.version}'|" Gemfile
     sed -i -e "s|ruby 3.4.[0-9]\+p[0-9]\+|ruby ${ruby.version}|" Gemfile.lock
     sed -i -e "s|3.4.[0-9]\+|${ruby.version}|" .ruby-version
     ${jq}/bin/jq '. += {name: "Zammad", version: "${version}"}' package.json | ${moreutils}/bin/sponge package.json
   '';
```

Not really necessary (apart from that it shouldn't fail which it would with the ruby package gone and therefore this line needs to be touched).

Arguably it should be adjusted in master (or just dropped if it's not needed as it seems) but given that this is a security update and it's quite minor this seems like something to do down the line to avoid having another cycle of PR opening, merging, opening a combined backport PR and then gathering feedback cycle.
