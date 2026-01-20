From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uhd: fix Darwin build (fixes also Gnuradio build)
Date: Tue, 20 Jan 2026 17:49:22 +0000
Message-ID: <481933.c3774183068@nixpkgs.nixlore.dev>
In-Reply-To: <481933@nixpkgs.nixlore.dev>
References: <481933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481933#issuecomment-3774183068
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the approvals. I just checked, and since `gr-uhd-rfnoc` feature depends upon the `gr-uhd` feature according to the configurePhase, there's no need to check if either of them is enabled with `hasFeature`:

```
-- Configuring gr-uhd support...
--   Dependency Boost_FOUND = TRUE
--   Dependency UHD_FOUND = TRUE
--   Dependency ENABLE_GNURADIO_RUNTIME = TRUE
--   Dependency ENABLE_GR_FILTER = TRUE
--   Dependency ENABLE_GR_BLOCKS = TRUE
--   Dependency ENABLE_GR_ANALOG = TRUE
--   Enabling gr-uhd support.
--   Override with -DENABLE_GR_UHD=ON/OFF
--
-- Configuring gr-uhd UHD 4.0 RFNoC support...
--   Dependency ENABLE_GR_UHD = TRUE
--   Dependency UHD_FOUR_POINT_OH_RFNOC = TRUE
--   Enabling gr-uhd UHD 4.0 RFNoC support.
--   Override with -DENABLE_UHD_RFNOC=ON/OFF
--   UHD Version: 4.9.0.0-0-unknown

```

Hence the last force push.
