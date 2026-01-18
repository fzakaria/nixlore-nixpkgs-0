From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use AWS CLI v2
Date: Sun, 18 Jan 2026 23:09:59 +0000
Message-ID: <481457.c3765853873@nixpkgs.nixlore.dev>
In-Reply-To: <481457@nixpkgs.nixlore.dev>
References: <481457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481457#issuecomment-3765853873
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fetchs3 with awscli2 :heavy_check_mark: 

```nix
simple = testers.invalidateFetcherByDrvHash fetchs3 {
  s3url = "s3://[secret]/README.md";
  hash = "sha256-[secret]";
  credentials = {
    access_key_id = "[secret]";
    secret_access_key = "[secret]";
    session_token = "[secret]";
  };
};
```

correctly downloads the file.

Unfortunately, we don't have a simple way to write a simple automated test for the `fetchs3` fetcher because S3 buckets are supposed to be private. But we can write a test with this fetcher while running a minimal S3 server.
