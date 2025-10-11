From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Sat, 11 Oct 2025 16:11:01 +0000
Message-ID: <450865.c3393459804@nixpkgs.nixlore.dev>
In-Reply-To: <450865@nixpkgs.nixlore.dev>
References: <450865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450865#issuecomment-3393459804
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't confirm this works on staging because `aarch64-linux` `pkgsStatic.openssl` fails some tests. 
#451044

```
02-test_errstr.t ......................... 
# The results of this test will end up in test-runs/test_errstr
1..137
../../util/wrap.pl ../../apps/openssl errstr 80000005 => 0
not ok 1 - match 'I/O error' (80000005) with one of ( 'Input/output error', 'reason(5)' )

#   Failed test 'match 'I/O error' (80000005) with one of ( 'Input/output error', 'reason(5)' )'
#   at test/recipes/02-test_errstr.t line 77.
../../util/wrap.pl ../../apps/openssl errstr 8000007a => 0
not ok 2 - match 'Quota exceeded' (8000007a) with one of ( 'Disk quota exceeded', 'reason(122)' )

#   Failed test 'match 'Quota exceeded' (8000007a) with one of ( 'Disk quota exceeded', 'reason(122)' )'
#   at test/recipes/02-test_errstr.t line 77.
../../util/wrap.pl ../../apps/openssl errstr 80000009 => 0
ok 3 - match 'Bad file descriptor' (80000009) with one of ( 'Bad file descriptor', 'reason(9)' )
../../util/wrap.pl ../../apps/openssl errstr 80000028 => 0
not ok 4 - match 'Symbolic link loop' (80000028) with one of ( 'Too many levels of symbolic links', 'reason(40)' )
openssl-static-aarch64-unknown-linux-musl> Test Summary Report
openssl-static-aarch64-unknown-linux-musl> -------------------
openssl-static-aarch64-unknown-linux-musl> 02-test_errstr.t                       (Wstat: 18688 (exited 73) Tests: 137 Failed: 73)
openssl-static-aarch64-unknown-linux-musl>   Failed tests:  1-2, 4, 10-11, 14, 16, 18-22, 25-28, 30
openssl-static-aarch64-unknown-linux-musl>                 37-38, 40-43, 47-49, 52-53, 56, 59, 61
openssl-static-aarch64-unknown-linux-musl>                 63-65, 67-68, 70, 72-73, 75, 81-82, 87-88
openssl-static-aarch64-unknown-linux-musl>                 90-94, 96, 98-99, 101-102, 104-106, 108
openssl-static-aarch64-unknown-linux-musl>                 111-112, 114, 116-119, 121-123, 128, 130-133
openssl-static-aarch64-unknown-linux-musl>   Non-zero exit status: 73
openssl-static-aarch64-unknown-linux-musl> Files=350, Tests=4025, 684 wallclock secs ( 7.16 usr  2.51 sys + 529.42 cusr 351.89 csys = 890.98 CPU)
```
