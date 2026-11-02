From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Mon, 02 Nov 2026 16:39:45 +0000
Message-ID: <580634.rc4445025811@nixpkgs.nixlore.dev>
In-Reply-To: <580634.patch.94528f73aba7@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev> <580634.patch.94528f73aba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#discussion_r4445025811
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
> @@ -1,289 +1,82 @@
> [...]
> +        machine.send_key("ctrl-l")
> +        machine.send_chars("chrome://version\n")
> +        machine.wait_for_window("About Version")
> +        machine.screenshot("version")
> +
> +        machine.send_key("tab")
> +        machine.send_key("spc")
> +        clipboard = machine.succeed("xclip -out")

I think the previous test had some remark on how the copy clipboard thing is flakey:
```
                assert False, f"copying twice in a row does not work properly: {clipboard}"
```

How do you deal with this? Is that not a concern anymore?
