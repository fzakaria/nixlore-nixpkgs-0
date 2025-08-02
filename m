From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/glance.configFile AND/OR glance.extraConfig
Date: Sat, 02 Aug 2025 11:38:33 +0000
Message-ID: <426790.c3146452530@nixpkgs.nixlore.dev>
In-Reply-To: <426790@nixpkgs.nixlore.dev>
References: <426790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426790#issuecomment-3146452530
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd argue it's removing complexity.
> Instead of converting yaml to nix back to yaml, it's just copying or symlinking the yaml file to the correct location.

The `$include` solution won't do that. (But the advantage of using `importJSON` and similar is that the configuration becomes inspectable to Nix, which is important for the functionality of many modules like checks and integration.)

Freeform but structured settings is the sweet spot NixOS has selected to balance flexibility and not having to run on a treadmill to keep up with upstream additions, with the composability that is core to the NixOS model.

I don't think that everyone has to immediately convert their configurations to Nix (although it's certainly the only way to achieve the full benefit of the system), but I believe that we don't need to go against RFC 42 to allow that. The lack of a native `importYAML` does make things a bit uglier in some cases, but it shouldn't be necessary here anyway.

`configFile` options that bypass the structured interface may be acceptable in some cases (though you can also just directly override `environment.etc.*` most of the time if you want to bypass the system), but we definitely wouldn't accept more stringy `extraConfig` options for software with a well-supported structured format). In this particular case you should be able to easily achieve the functionality of both without any additional configuration surface in the module, so if `$include` worka as described in the manual I think this issue could be closed?

And yeah Home Manage's `mkOutOfStoreSymlink` is definitely not something we'd upstream. But you can use `environment.etc.*` to set up a direct link to whatever path you want if it's the setup you're aiming for. It will break rollbacks for the relevant service, of course.
