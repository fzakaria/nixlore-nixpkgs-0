From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Tue, 02 Sep 2025 06:04:26 +0000
Message-ID: <435345.c3243893820@nixpkgs.nixlore.dev>
In-Reply-To: <435345@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#issuecomment-3243893820
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some progress on the distpack build but not finished yet.

I've also been looking at an alternative to this PR, instead of using go.dev binaries we could build our own bootstraps from 1.4 and upload them to tarballs.nixos.org.  


```mermaid
flowchart TB
    A[1.4]-->|.....| B[1.22]
    B-->b0[x86_64-linux]
    b0
    B-->b1[aarch64-linux]
    B-->b2[x86_64-freebsd]
    B-->b3[aarch64-darwin]
    subgraph cross trunk build jobs
    b1
    b2
    b3
    end
	T["tarballs.nixos.org"]
	b0 -->U[upload]
    b1 -->U[upload]
    b2 -->U[upload]
    b3 -->U[upload]
    U-->T
    T-->|1.22 bootstrap|F[1.25 ]
```

For now I'd start with just a couple of platforms but once it is wired up it'll be simple enough to expand to more platforms (bsd/darwin/linux).

We can't do linux -> darwin cross at the moment but it is being worked on, IIRC it should happen in the next few months.

@Mic92 You have access to tarballs.nixos.org, WDTY?
