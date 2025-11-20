From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add `syncModels` to remove models not defined in `loadModels`
Date: Thu, 20 Nov 2025 22:58:06 +0000
Message-ID: <463358.c3560496055@nixpkgs.nixlore.dev>
In-Reply-To: <463358@nixpkgs.nixlore.dev>
References: <463358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463358#issuecomment-3560496055
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the implementation to use `parallel --tag`, which should be faster (network throughput is the bottleneck, though, so probably not much faster), and should make it easier to identify the problematic model from service logs (`ollama-model-loader.service`) if an error occurs (since ollama doesn't identify the model it was trying to download in its stderr output). As a bonus, the script has ended up quite concise.

@CodedNil I'm reasonably confident in the implementation, but I'd appreciate it if you would test downloading a new model, how it reacts to requesting a model that doesn't exist (also at the same time as a valid model, to make sure they don't interfere), and removing old models.
