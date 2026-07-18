From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Sat, 18 Jul 2026 23:52:10 +0000
Message-ID: <507676.c5013405171@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-5013405171
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the bulk of the remaining commits mechanically guard cross-module reads with `or <default>` clauses, where the fallback matches the declared default of each option. That's mostly or false, but not always, see commits.

IMO this is a nonstarter. This means that modules are essentially *guessing* what another module's default value *would be*, with no system to ensure these facts stay in sync. We can't just be duplicating information like this; there have to be authoritative sources of truth.

Furthermore, often the use of that value is only reasonable because of the circumstances it creates. e.g. in `initrd.nix`, you have `"/etc/hostname".text = config.networking.hostName or config.system.nixos.distroId;`, but setting that to `config.networking.hostName` only makes sense because stage 2 was going to set the hostname to that value anyway; otherwise it's much less clear what the right default for that should be.

I understand the majority of these are just trivial cases like `enable`-style options where the default is obvious and the "circumstances it creates" are none. But I still think it speaks to these things being better done as organizational refactors, like `boot.initrd.systemd.contents."/etc/hostname"` being better set by the module that declares the `networking.hostName` option. What if we decided to enable polkit by default? Does that then mean that polkit is a "core" module, expanding the scope of the "core" set, and remotely making the `security.pam.services = mkIf (config.security.polkit.enable or false)` fallback unnecessary? Or does it mean this fallback should be changed to true even though `run0` won't be able to use polkit since the module setting up polkit doesn't exist? Or does it mean that this condition should vary depending on whether the polkit option even exists? All of these are pretty bad choices, and I think it speaks to the obvious solution that `run0` should just have its own module separate from either of these.

I'd welcome the refactors. Trying to paper over them like this seems like a step backward to me. It duplicates logic, creates invalid circumstances, and makes it harder to decide how future changes should be made.
