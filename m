From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 2.43.0 -> 2.44.0
Date: Tue, 09 Dec 2025 19:46:26 +0000
Message-ID: <467916.c3633987890@nixpkgs.nixlore.dev>
In-Reply-To: <467916@nixpkgs.nixlore.dev>
References: <467916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467916#issuecomment-3633987890
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems upstream sets another option: https://github.com/googleapis/google-cloud-cpp/blob/826dd38828baf678be4e83e2909f595b933ee25f/ci/cloudbuild/builds/check-api.sh#L51, GOOGLE_CLOUD_CPP_ENABLE for this.

The `apis` argument of our derivation will be forwarded to `-DGOOGLE_CLOUD_CPP_ENABLE` if different than the default value `[ "*" ]`.
I'm not sure we want to change this behavior.

TBH, I don't know what we should conclude from the build failure without my `universe_domain`-related patch.
According to me, there can be two cases:
1. `universe_domain` is now expected to be enabled by default, but they somehow forgot to update [`GOOGLE_CLOUD_CPP_LEGACY_FEATURES`](https://github.com/googleapis/google-cloud-cpp/blob/v2.44.0/cmake/GoogleCloudCppFeatures.cmake#L23-L24)
2. `google-cloud-cpp` is supposed to build fine without `universe_domain` being enabled. It not being the case is a bug in their cmake.
