From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 11:20:57 +0000
Message-ID: <512735.c4303950129@nixpkgs.nixlore.dev>
In-Reply-To: <512735@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4303950129
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also experienced this today. Changing the user-agent fixed the issue for me.

While testing, I added the `response.text` to the raised exception, which revealed the following message (manually formatted):
```
{
  "errors": [
    {
      "detail": "We are unable to process your request at this time. This usually means that you are
        in violation of our API data access policy (https://crates.io/data-access). Please email
        help@crates.io and provide the request id b874fda9-5523-3db7-3c1a-f84d3db0a664"
    }
  ]
}
```

The https://crates.io/data-access#api page states:
1. A maximum of 1 request per second, and
2. A user-agent header that identifies your application. We strongly suggest providing a way for us to contact you (whether through a repository, or an e-mail address, or whatever is appropriate) so that we can reach out to work with you should there be issues.

Setting the user-agent would conform to 2., which sounds like the correct solution. It seems 1. is not actually enforced while downloading crates or the existing retry logic handles rate limits.
