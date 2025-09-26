From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.8.0 -> 2.9.2
Date: Fri, 26 Sep 2025 11:35:17 +0000
Message-ID: <446279.c3338252335@nixpkgs.nixlore.dev>
In-Reply-To: <446279@nixpkgs.nixlore.dev>
References: <446279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446279#issuecomment-3338252335
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for running the dependency tests. I went through some of them:
- dask-awkward
- islpy
- units-llnl
- fastjet
All of them also fail on the master commit I branched off of (724b779c092df120ee49c18a7bf0d2cf38fb4f51).

What is the path forward here? I see two options:

(1) I go systematically through all failing packages in the list above and double check if they fail on  724b779c092df120ee49c18a7bf0d2cf38fb4f51 as well. If yes, I ignore it. If not, I assume that the failure has been introduced by my patch and I try to solve it. As soon as we are sure that this patch does not introduce *additional* problems with existing packages, we merge.
(2) I to ping all respective maintainers to fix their packages and after all is fixed, I try to submit the nanobind upgrade again.

My preferred option would be (1). What do you think? What is the standard procedure?
