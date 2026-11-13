From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmtrust: 0.1.1 -> 0.2.0
Date: Fri, 13 Nov 2026 19:06:48 +0000
Message-ID: <551739.rc4567467438@nixpkgs.nixlore.dev>
In-Reply-To: <551739.patch.819a8de5635f@nixpkgs.nixlore.dev>
References: <551739@nixpkgs.nixlore.dev> <551739.patch.819a8de5635f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551739#discussion_r4567467438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -368,6 +368,12 @@
> [...]
>  - `programs.envision` has been removed because the `envision` package was unmaintained and thus dropped from nixpkgs.
>  
> +- `services.nmtrust` binds units by their full unit name. An entry such as `"mailsync.timer"` previously bound `mailsync.service`, leaving the timer firing in every trust state; entries are now routed to the option set owning their type, and unbindable types are rejected at evaluation time.
> +
> +- `services.nmtrust` now forces `wantedBy` on bound units, which are controlled by the trust targets alone. A unit declaring its own `wantedBy` elsewhere stayed needed in every trust state, so the binding silently did nothing.
> +
> +- `services.nmtrust` ignores loopback when evaluating trust. Counting NetworkManager-managed `lo` put every host in the mixed branch, which `mixedPolicy = "untrusted"` resolved to untrusted, so the trusted state was unreachable and trusted-bound units never ran. They now start as intended, and an explicit `lo` exclusion is no longer needed.
> +

Please group them together and rather make a list like:

````
- `services.nmtrust` received a major update. The following changes must be considered when updating:
  - very important
  - important
  - also very important change
````
