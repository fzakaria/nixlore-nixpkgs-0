From: "ralichkov" <ralichkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/glance.configFile AND/OR glance.extraConfig
Date: Mon, 13 Oct 2025 21:21:39 +0000
Message-ID: <426790.c3399106465@nixpkgs.nixlore.dev>
In-Reply-To: <426790@nixpkgs.nixlore.dev>
References: <426790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426790#issuecomment-3399106465
X-GitHub-Login: ralichkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. First, I'd like to thank @emilazy for looking into how Glance works in regards this particular issue.
The suggested fix doesn't work as intended because the module already sets a default value for `glance.settings.pages`.
What worked for me was to:
1. Remove the `pages:` key from my YAML config to avoid duplication
2. Set `services.glance.settings.pages = [ { "$include" = "${./glance.yml}"; ] }`

But this is just awful. I agree that symlinks are not the way, but is there anything wrong with having it in-store?
If not, I'm happy to work on a little fix for this.
