From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: various mount-related fixes
Date: Mon, 15 Sep 2025 22:04:04 +0000
Message-ID: <443001.rc2350221398@nixpkgs.nixlore.dev>
In-Reply-To: <443001.patch.cd961a6683dc@nixpkgs.nixlore.dev>
References: <443001@nixpkgs.nixlore.dev> <443001.patch.cd961a6683dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443001#discussion_r2350221398
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1189,6 +1199,17 @@ won't take effect until you reboot the system.
> [...]
>  
>      for (unit, unit_state) in &current_active_units {
> +        // Don't touch units not explicitly written by NixOS (e.g. units created by generators in
> +        // /run/systemd/generator*)
> +        if !unit_state
> +            .proxy
> +            .get("org.freedesktop.systemd1.Unit", "FragmentPath")
> +            .map(|fragment_path: String| fragment_path.starts_with("/etc/systemd/system"))

Would checking for `UnitFileState=generated` be better?
