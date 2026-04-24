From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powershell: crash on `sudo pwsh`, "Couldn't find a valid ICU package installed on the system"
Date: Fri, 24 Apr 2026 22:27:52 +0000
Message-ID: <510681.c4316777469@nixpkgs.nixlore.dev>
In-Reply-To: <510681@nixpkgs.nixlore.dev>
References: <510681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510681#issuecomment-4316777469
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be simpler to use `wrapProgram $out/share/powershell/pwsh` (which implicitly moves `pwsh` to `.pwsh-wrapped`), then do `cp $out/share/powershell/pwsh $out/bin/`. But your fix looks good already. Would you like to create a PR?

For 1, yes, removing `--set TERM` (or using `--set-default`) should not be a problem. For 2 and 3, I'm not sure either; it might be better to do them in a module.
