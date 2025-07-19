From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: perl5 or related
Date: Sat, 19 Jul 2025 17:29:36 +0000
Message-ID: <426445.c3092469763@nixpkgs.nixlore.dev>
In-Reply-To: <426445@nixpkgs.nixlore.dev>
References: <426445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426445#issuecomment-3092469763
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is most likely not related to perl or that particular package, but something referring to its' store path `/nix/store/adsaw3miv0xqql592jy07drj6r1r2rpp-perl5.40.0-HTML-Tagset-3.20` in some indirect way that would avoid pulling it into store before that.
You can "work-around" that particular one by doing:
```bash
nix-store --realise /nix/store/adsaw3miv0xqql592jy07drj6r1r2rpp-perl5.40.0-HTML-Tagset-3.20
```
But it would not help much with finding the problem.

---

You mentioned `running off a nixpkgs fork...rebased on nixos-25.05 (at 18th of July 2025 at 17.15 UTC)`.
If it is true your fork should be based on `nixos-25.05.806427.32a4e8794210` (latest channel version of `nixos-25.05`) and version of that package should have that store path (assuming your fork does not have something changing it):
https://hydra.nixos.org/job/nixos/release-25.05/nixpkgs.perl540Packages.HTMLTagset.x86_64-linux/all
https://hydra.nixos.org/build/301475169#tabs-details
