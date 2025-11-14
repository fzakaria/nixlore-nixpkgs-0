From: "deefdragon" <deefdragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Fri, 14 Nov 2025 06:58:07 +0000
Message-ID: <456953.c3531195013@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3531195013
X-GitHub-Login: deefdragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im on nixos, so Im running go build directly. `CGO_ENABLED=1 GOOS=linux go build -installsuffix cgo -o main .` and tossing into the dockerfile mentioned. 

I was able to confirm that at least SOMETHING has changed that impacts CGO_ENABLED=0.

Running the above command build with CGO 0 and `go_1_24` from `release-25.05` results in a functional container. with CGO 1, I get the `/main: not found` error in the container.

For `go_1_25` pulled from `staging`, I get the `/main: not found` error regardless of CGO being 1 or 0.


(As an aside, the fact that CGO_ENABLED=1 causes problems regardless is a problem for me in one particular project because I rely on a webp c binary, and can't build them with CGO 0. This results in being not able to locally execute my e2e tests because I can't build the docker images. That's likely a different problem however. Should I make a ticket for that after this is addressed?).
