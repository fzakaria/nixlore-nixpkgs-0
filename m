From: "parisseb" <parisseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 13:48:54 +0000
Message-ID: <463804.c3566728558@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566728558
X-GitHub-Login: parisseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ptrend is used later for a check to insure that 4 operations can be done in the same loop iteration.
for (;ptr<ptrend;ptrN+=4,ptr+=4){
#ifdef CPU_SIMD
	      Vec4q x; x.load(ptr);
...
If cmax==3, then cmax-4==-1 and this check will never be true.
If this raises a runtime error with clang, and there is no compilation flag to avoid that, then I'm afraid giac should not be compiled with clang, because I'm doing that many times...
