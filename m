From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.2 -> 2.4.3
Date: Thu, 20 Nov 2025 06:56:22 +0000
Message-ID: <461294.c3556223338@nixpkgs.nixlore.dev>
In-Reply-To: <461294@nixpkgs.nixlore.dev>
References: <461294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461294#issuecomment-3556223338
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are very problematic, because it uses the ipc path, which for the tests is `/tmp/verge/clash-verge-service-test.sock`, enabling the test make the test dependent on external path(/tmp).
The test expect the socket's permission to be 777, but it's 755 in the github action above. I could build it locally, however, so maybe we need to find a new path for the test, or we just disable the tests.
