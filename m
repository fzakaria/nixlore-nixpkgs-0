From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation/Feature: Preferred install option for packages
Date: Tue, 14 Jul 2026 17:35:04 +0000
Message-ID: <540501.c4972153316@nixpkgs.nixlore.dev>
In-Reply-To: <540501@nixpkgs.nixlore.dev>
References: <540501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540501#issuecomment-4972153316
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lack of a proper structured documentation for the intended package usage is real

But I think there is multiple problem with your implementation suggestion:

1. The name `preferredInstallOption` is semantically confusing
	1. "preffered" does not mean required, should it be required instead?
		- if yes: it shouldn't just be a `meta` but a check
		- if not: why? and I do not see how this would be acceptable since packages doesn't even have a `meta.description` (which is the main arbitrary string documentation attribute) of their own
	2. "install" in nixpkgs doesn't exactly mean "this is to which attr this package should be passed" (to understand what I mean, see https://nixos.org/manual/nixpkgs/ + search "install")
	3. "option" misleading with NixOS / Home Manager / etc module options **unless** this is what you meant and something like `"run"` or `"shell"` should not be accepted
4. If the "preferredInstallOption" can be different for each package/program, then that attribute should be assigned per package/program, nor as a module `meta`
5. What should `preferredInstallOption` accept exactly?
	- A str / listOf str **from an enum** representing the exhaustive "installOptions" (in which case it creates another problem which is to make the enum exhaustive enough)
	- listOf str (and again in which case I do not see how this would be acceptable since packages doesn't even have a `meta.description` (which is the main arbitrary string documentation attribute) of their own)
