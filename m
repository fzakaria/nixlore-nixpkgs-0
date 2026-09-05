From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] repath-studio: fix flaky tests in sandbox
Date: Sat, 05 Sep 2026 07:11:56 +0000
Message-ID: <558384.rc3939822645@nixpkgs.nixlore.dev>
In-Reply-To: <558384.patch.a11e6f1a69ce@nixpkgs.nixlore.dev>
References: <558384@nixpkgs.nixlore.dev> <558384.patch.a11e6f1a69ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558384#discussion_r3939822645
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/repath-studio.nix b/nixos/tests/repath-studio.nix
> @@ -52,16 +52,28 @@
> [...]
> +        status, _ = machine.execute("su - alice -c \"DISPLAY=:0 xdotool search --name 'Save File'\"")
> +        if status == 0:
> +            break
> +        machine.execute("su - alice -c \"DISPLAY=:0 xdotool click 1\"")
> +        machine.sleep(1)
> +
> +    # wait for the GTK dialog to focus the text input field
> +    machine.sleep(3)

I couldn't do it with `wait_until_succeeds` or some other way to avoid these `sleep` calls. If I notice it is behaving flakily I will investigate it again.
