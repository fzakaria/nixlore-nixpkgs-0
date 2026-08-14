From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Fri, 14 Aug 2026 00:31:56 +0000
Message-ID: <539430.c5287972061@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5287972061
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As there are 8 cores natively on the CPU, I ran it again with 16 threads to help ensure core contention and the results still look correct

```
 1..3 | ForEach-Object {
>>   .\atomic-cross-dll-test.exe 16 500000
>> }
native architecture: ARM64
threads: 16 (8 EXE, 8 DLL)
iterations per thread: 500000
expected: 8000000
observed: 8000000
PASS
native architecture: ARM64
threads: 16 (8 EXE, 8 DLL)
iterations per thread: 500000
expected: 8000000
observed: 8000000
PASS
native architecture: ARM64
threads: 16 (8 EXE, 8 DLL)
iterations per thread: 500000
expected: 8000000
observed: 8000000
PASS
```
