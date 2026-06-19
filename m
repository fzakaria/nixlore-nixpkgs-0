From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 03:00:15 +0000
Message-ID: <533120.c4748111655@nixpkgs.nixlore.dev>
In-Reply-To: <533120@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#issuecomment-4748111655
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error is caused because the dependency openapv's build is not available (hence considered as error). Though I can see it on hydra success :thinking: . 

```console
$ rg 'error' 3_review\ \(aarch64-linux\).txt
1981:2026-06-19T02:07:51.9886757Z   /nix/store/f8j9qnqdwwylgdm97lzk60ji6awsr3hs-libgpg-error-1.59
2354:2026-06-19T02:07:52.7075608Z copying path '/nix/store/f8j9qnqdwwylgdm97lzk60ji6awsr3hs-libgpg-error-1.59' from 'https://cache.nixos.org'...
2495:2026-06-19T02:07:53.5274865Z error: hash mismatch importing path '/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2';
2498:2026-06-19T02:07:53.5310758Z error: path '/nix/store/0mg3mag909yg8pk14cjsppxs2px7iqfv-openapv-0.2.1.2' is required, but there is no substituter that can build it
2718:2026-06-19T02:07:55.0262440Z error: some references of path '/nix/store/x57wbkqyx80h7lhdziqh7ikwg8lgraxc-ffmpeg-8.1-lib' could not be realised
2719:2026-06-19T02:07:55.0263944Z error: some references of path '/nix/store/gbfkv4z5rp2s3raznrvgq6g2rxhy2lc1-ffmpeg-headless-8.1-lib' could not be realised
2720:2026-06-19T02:07:55.0264913Z error: some references of path '/nix/store/dsgc2wnnlwgfmfngz0nh2ivah3b2l7c5-chromaprint-1.6.0' could not be realised
2735:2026-06-19T02:07:55.4759995Z error: some references of path '/nix/store/qp7flgldg467iapqhzc0gdggp6y6hqk1-pipewire-1.6.5' could not be realised
2736:2026-06-19T02:07:55.4761201Z error: some references of path '/nix/store/5q5k6avvm04q4zm1mw1l0rw6dfqikgc8-openal-soft-1.24.3' could not be realised
2737:2026-06-19T02:07:55.4771152Z error: some references of path '/nix/store/ibyv8x6n1isz58kmc1q6vg9k6s2wvdjr-gst-plugins-bad-1.26.11' could not be realised
2942:2026-06-19T02:07:58.2940171Z error: some references of path '/nix/store/79j9mr5x92564xvjm18k4hmnmjssfng9-qtwebengine-6.11.0' could not be realised
2943:2026-06-19T02:07:59.2007416Z error: some references of path '/nix/store/cq96m92y9bjg508289karsa4icw2kdwp-qtmultimedia-6.11.0' could not be realised
2944:2026-06-19T02:07:59.2008391Z error: some references of path '/nix/store/n372k2lapkid8gnc9wk6d4vzkq14kn7l-qtspeech-6.11.0' could not be realised
2945:2026-06-19T02:07:59.2009211Z error: some references of path '/nix/store/kkpa9nb9k8zl9yvk0jf5rlds0z1ifdwg-python3.13-pyqt6-6.11.0' could not be realised
2946:2026-06-19T02:07:59.2010076Z error: some references of path '/nix/store/5gsfdd8g44j7zg6hc7wzgxv0n0sq97vl-python3.13-pyqt6-6.11.0-dev' could not be realised
2947:2026-06-19T02:07:59.2011257Z error: some substitutes for the outputs of derivation '/nix/store/z988hrjwnif5xcj6kvd5rvs7jqfcl944-python3.13-pyqt6-6.11.0.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
2948:2026-06-19T02:07:59.2012297Z error: Cannot build '/nix/store/8c7qz5f7ijiwlm2y74s3cnwsvwvxmr7l-patchance-1.4.0.drv'.
2952:2026-06-19T02:07:59.2014391Z error: Build failed due to failed dependency
2953:2026-06-19T02:07:59.2014798Z error: Cannot build '/nix/store/ia5di9yzf4b9s6s0x0p9nc8mmnxksnwm-review-shell.drv'.
2957:2026-06-19T02:07:59.2044021Z error: Build failed due to failed dependency
2963:2026-06-19T02:07:59.4945343Z error: build log of '/nix/store/8c7qz5f7ijiwlm2y74s3cnwsvwvxmr7l-patchance-1.4.0.drv^*' is not available
```
