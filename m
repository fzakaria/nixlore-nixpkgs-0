From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Tue, 18 Aug 2026 00:43:38 +0000
Message-ID: <461073.rc3800011407@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3800011407
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/udp514-journal.nix b/nixos/modules/services/logging/udp514-journal.nix
> @@ -0,0 +1,90 @@
> [...]
> +        PrivateUsers = "self";
> +        PrivateNetwork = "on";
> +        RestrictAddressFamilies = [ "AF_UNIX" ];
> +        RestrictNamespaces = true;
> +        RestrictSUIDSGID = true;
> +        RestrictRealtime = true;
> +        LockPersonality = true;
> +        SystemCallArchitectures = "native";

```suggestion
        SystemCallArchitectures = "native";
        SystemCallFilter = [
          "@system-service"
          "~@privileged"
          "~@resources"
        ];
```
