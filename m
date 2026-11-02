From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.chromium: migrate to runTest, simplify, nspawn
Date: Mon, 02 Nov 2026 17:20:08 +0000
Message-ID: <580634.rc4445466174@nixpkgs.nixlore.dev>
In-Reply-To: <580634.rc4445025811@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev> <580634.rc4445025811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634#discussion_r4445466174
X-GitHub-Login: emilylange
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

There is not much information to work with, but I can imagine this was introduced all the way back in c78c7645478ba95f8c654ed79e63a6e7f715c82d to make sure the `chrome://sandbox` tab didn't crash immediately after the first copy succeeded. Meaning not the copy itself is flaky, but the lifetime of the tab. Which.. I don't get why it would crash?

I have no good answer to that besides the anecdotal evidence that in the years I've been running this VM test now, I can't remember a single time when this assertion would trip.

So I think this is a thing of the past and not relevant anymore.
