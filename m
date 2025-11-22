From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 13:32:14 +0000
Message-ID: <463804.c3566718528@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566718528
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is a problem with the above snippet, it is not in `&buffer[C]` (this does not access memory since `&array[x]` is the same as `array+x` by the spec, and pointers that point to one past the end of an array are well-defined in C), but rather with `&buffer[0]+cmax-4`. Pointer arithmetic is undefined behaviour if it does not stay between the start of the array and one past the end of the array, regardless of whether the pointer is dereferenced or not. I am a bit skeptical that Clang would break this case in practice, though.

(Thanks a lot to the both of you for investigating this, by the way!)
