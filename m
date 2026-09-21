From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] aws-*: upgrade AWS C libraries to latest versions
Date: Mon, 21 Sep 2026 17:40:55 +0000
Message-ID: <565568.c5764876404@nixpkgs.nixlore.dev>
In-Reply-To: <565568@nixpkgs.nixlore.dev>
References: <565568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565568#issuecomment-5764876404
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for rebasing, and wow, that's very interesting that this succeeding for you, thanks for letting me know. I've retested on your rebase branch, and I can confirm that this test is very reproducibly failing on my system.

Let's look into this - perhaps it's some difference in our systems? I'm on Linux 7.2, and I'm on a btrfs filesystem, so I could see one of those causing the discrepancy.

Here is the specific check that is failing: https://github.com/awslabs/aws-c-common/blob/v1.0.0/tests/file_test.c#L666
And here is the full output from my test log:
```
450/497 Testing: test_file_path_read_from_offset_direct_io
450/497 Test: test_file_path_read_from_offset_direct_io
Command: "/build/source/build/tests/aws-c-common-tests" "test_file_path_read_from_offset_direct_io"
Directory: /build/source/build/tests
"test_file_path_read_from_offset_direct_io" start time: Sep 21 17:20 UTC
Output:
----------------------------------------------------------
[ERROR] [2026-09-21T17:20:29Z] [00007ffff7e54780] [Unknown] - aws_file_path_read_from_offset_direct_io: offset 1, buffer pointer 0x555555697000 must all 
be aligned to page size 4096
***FAILURE*** Expected failure at aws_file_path_read_from_offset_direct_io(tester.file_path, 0, unaligned_size, &output_buf, &actual_read); got return va
lue 0 with last error 34
 [s_test_file_path_read_from_offset_direct_io(): /build/source/tests/file_test.c:666]
***FAILURE*** test_file_path_read_from_offset_direct_io [ FAILED ]
<end of output>
Test time =   0.01 sec
----------------------------------------------------------
Test Failed.
"test_file_path_read_from_offset_direct_io" end time: Sep 21 17:20 UTC
"test_file_path_read_from_offset_direct_io" time elapsed: 00:00:00
----------------------------------------------------------
```
It looks like this test is saying that a non-page-aligned direct IO read should be a failure, but it's actually succeeding on my system. I'll keep digging.
