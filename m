From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: add `loadModels` option
Date: Sat, 18 Jul 2026 15:36:22 +0000
Message-ID: <541069.c5011841318@nixpkgs.nixlore.dev>
In-Reply-To: <541069@nixpkgs.nixlore.dev>
References: <541069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541069#issuecomment-5011841318
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. Since llama-swap is a generic AI proxy/lb I'm against having llama.cpp specific code acting in the llama-swap part, especially since the actual `services.llama-cpp` module has no equivalent.
> 
> I think this PR could be re-purposed to be within the `services.llama-cpp` module. You could make the pre-load target configurable so it could be put infront of `llama-swap.service`, maybe `wantedBy`. And with a proper pre-service oneshot job it shouldn't need `TimeoutStartSec = infinity` AFAICT

Refusing to have llama-cpp specific code in llama-swap NixOS module in this case makes little sense because it will end up being used with llama-cpp anyway, I know that stable-diffusion-cpp exists but most people are using llama-swap primarily with llama-cpp, there is nothing preventing the llama-swap module having special logic for BOTH llama and diffusion cpp because it is a generic interface like you said.

Also the `llama-cpp` NixOS module is perfectly capable of downloading models from hf repos as it is now because it directly runs the llama-cpp server and it can download models in peace, llama-swap however is the one that requires just can't help but kill llama-server over and over so it needs some help from NixOS, so it would be very unfair of you to tell me to shove the logic that will primarily help llama-swap into the llama-cpp NixOS module which will not benefit from it at all because it already can do it.
