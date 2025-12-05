From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Fri, 05 Dec 2025 18:38:02 +0000
Message-ID: <463615.c3618074428@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3618074428
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been traveling so haven't gotten to check this recently, but I figured it out now. It was simple, but frustrating. On the old version I'd mentioned in my issue, I never had to install a separate CJK font and CJK simply worked.

On this latest version, the only way to make it work is to also install the `noto-fonts-cjk-sans` and `noto-fonts-cjk-serif` fonts and declare `fonts.fontconfig.enable = true`. Then it works.

This is the ONLY way that Chrome sees those extra fonts and populates them in its font list. I tried all the suggestions in here as well and narrowed it down to this being the minimal solution that fixes this regression introduced sometime after `141.0.7390.122`
