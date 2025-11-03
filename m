From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Mon, 03 Nov 2025 11:35:09 +0000
Message-ID: <442017.c3480076411@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#issuecomment-3480076411
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simplified the implementation and dropped `cmakeEntryTypes`.

Now, CMake boolean values are expected to be either `cmakeEntries[enableFoo] == ON` or `cmakEntries[enableFoo] == OFF`. Values from `{ cmakeEntries.enableFoo = true; }` will be canonicalized at the setup-hook source time. Other supported values supported by CMake are also acceptable. Helper Bash functions `canonicalizeCMakeBool`, `cmakeBoolToBash`, and `testCMakeBool` helps users handle them.
