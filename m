From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] aws-*: upgrade AWS C libraries to latest versions
Date: Mon, 21 Sep 2026 15:31:38 +0000
Message-ID: <565568.r5268536037@nixpkgs.nixlore.dev>
In-Reply-To: <565568@nixpkgs.nixlore.dev>
References: <565568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565568#pullrequestreview-5268536037
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please rebase onto `git merge-base master staging`, that way we can test out just the bumps here against the existing cache without picking up unrelated mass rebuilds from staging.

I did this locally and got a test failure in aws-c-common:

```
99% tests passed, 1 tests failed out of 497

Total Test time (real) =   5.62 sec

The following tests FAILED:
        450 - test_file_path_read_from_offset_direct_io (Failed)
```

I see an upstream issue which may be related: https://github.com/awslabs/aws-c-common/issues/1274
We'll need to either resolve this, or disable it temporarily if the failure is not harmful to the package's functionality.
