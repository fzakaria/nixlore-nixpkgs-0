From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: always use c++20
Date: Mon, 23 Mar 2026 15:38:59 +0000
Message-ID: <500088.c4111589788@nixpkgs.nixlore.dev>
In-Reply-To: <500088@nixpkgs.nixlore.dev>
References: <500088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500088#issuecomment-4111589788
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have doubts about this change. For example it breaks pkgs that override `cxxStandard`, changes the ABI and require all downstream pkgs to use C++20. I looked at some other distros and they do not seem to do this.

google-cloud-app seems to use `opentelemetry::nostd` namespace to correctly use OTEL-cpp types, so it seems to me that it is supposed to be compatible with non-C++20 types. But maybe I am missing something.

If google-cloud-cpp requires C++20, maybe use `opentelemetry-cpp.override { cxxStandard = "20"; }` in google-cloud-cpp?
