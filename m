From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add `syncModels` to remove models not defined in `loadModels`
Date: Thu, 20 Nov 2025 21:45:54 +0000
Message-ID: <463358.c3560174296@nixpkgs.nixlore.dev>
In-Reply-To: <463358@nixpkgs.nixlore.dev>
References: <463358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463358#issuecomment-3560174296
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing. It seems there were two problems:
- I forgot to supply the binary paths in the script, since I was testing it in my shell
- `lib.escapeShellArg` surrounds the string in single quotes, which were matching incorrectly with the other single quotes surrounding it, leaving the models to be interpreted as commands surrounded by pipes instead of a regex

I fixed both, so hopefully it works now
