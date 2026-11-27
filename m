From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Fri, 27 Nov 2026 12:58:05 +0000
Message-ID: <573943.rc4719670115@nixpkgs.nixlore.dev>
In-Reply-To: <573943@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#discussion_r4719670115
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -769,6 +769,8 @@ The above example can be migrated via the following structured code block:
>    It previously followed the global `security.pam.u2f.enable` and `security.pam.yubico.enable`.
>    The per-service options default to the global ones, so only configurations that disable them for `polkit-1` see a change.
>  
> +- The D-Bus message buses no longer log "Ignoring duplicate name" warnings for most services. The buses now only read the system profile, and the packages in {option}`services.dbus.packages` are linked into it without their binaries. The session bus finds session services only through `XDG_DATA_DIRS`. Packages in {option}`environment.systemPackages` work as before. A session service is still found twice when the same package is installed in more than one profile, for example in {option}`environment.systemPackages` and a Home Manager profile.

fwiw we are past 26.11 branchoff, so this should probably go to 27.05 release notes unless you plan on backporting
