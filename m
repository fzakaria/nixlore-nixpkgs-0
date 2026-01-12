From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: Add accentColor and cursorTheme options
Date: Mon, 12 Jan 2026 10:17:32 +0000
Message-ID: <452174.r3649987171@nixpkgs.nixlore.dev>
In-Reply-To: <452174@nixpkgs.nixlore.dev>
References: <452174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452174#pullrequestreview-3649987171
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution but I am not convinced the added complexity is worth the maintenance burden.

Especially when the option is of limited use, not really part of GDM and the same goal can be easily achieved in user configuration:

```nix
programs.dconf.profiles.gdm.databases = [
  {
    settings."org/gnome/desktop/interface" = {
      accent-color = "purple";
      cursor-theme = "Foo";
    };
  }
];
environment.systemPackages = [ pkgs.foo-cursor-theme ];
```

As such, the only benefit is discovery but we have already decided with [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) that it is not our goal to replicate upstream documentation in the module system.

It would be acceptable to me if we added a generic GSettings schema validation support in vein of https://github.com/NixOS/nixpkgs/issues/321438 but adding individual settings that we do not expect many users to use just is not sustainable.
