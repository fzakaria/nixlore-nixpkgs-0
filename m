From: "deefdragon" <deefdragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Thu, 13 Nov 2025 09:56:52 +0000
Message-ID: <456953.c3526881044@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3526881044
X-GitHub-Login: deefdragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the CGO_ENABLED fix is working (or is the correct fix to begin with). I have been attempting to build executables that I load into docker images using go pulled from staging, and I'm getting a `exec /main: no such file or directory` when building with both CGO_ENABLED=1 and =0.

(I do still need to verify this is the result of the PIE change by comparing against a version from before the PIE work, but its extremely late for me RN)

dockerfile for context
```dockerfile

FROM my-base-image
COPY --chmod=777 main /
CMD ["/main"]

```
