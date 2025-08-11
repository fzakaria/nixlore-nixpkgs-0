From: "pujawadare" <pujawadare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: Do not remove bundled-python.
Date: Mon, 11 Aug 2025 03:42:43 +0000
Message-ID: <431428.c3173187260@nixpkgs.nixlore.dev>
In-Reply-To: <431428@nixpkgs.nixlore.dev>
References: <431428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431428#issuecomment-3173187260
X-GitHub-Login: pujawadare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cloud SDK defaults to bundled python for its execution, even if there is an external python available. CLOUDSDK_PYTHON is used to switch to other available python options. Since in this case bundled python is not present at all, this changes the behaviour and the CLI uses python available at the system.

Commands depending on the below mentioned modules may not work as intended when used with bundled python in some environments.
crcmod, grpcio, pyopenssl==24.2.1, google_crc32c, https://github.com/googleapis/enterprise-certificate-proxy/releases/download/v0.3.6/cryptography-42.0.7-{}.whl etc., are some modules that come shipped with bundled python.

The issue we ran into is with google_crc32c being absent for performing checksum operation on downloads.
