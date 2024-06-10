From: "m-redding" <m-redding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Mon, 10 Jun 2024 15:14:46 +0000
Message-ID: <315574.c2158632323@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2158632323
X-GitHub-Login: m-redding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix in Azure.Core will fix tools that were failing with "Request headers must contain only ASCII characters" coming from packages that use Azure.Identity or other Azure SDK libraries.

It doesn't seem like the "error NU1301: Unable to load the service index for source https://api.nuget.org/v3/index.json" is related to the Azure Identity SDK error, especially since setting the AZURE_TELEMETRY_DISABLED=1 doesn't work. The Azure.Core code-in-question is not run if that is set, which is true in all versions of Azure.Core.

@SuperSandro2000 I took a quick look and agree it seems likely that is also an issue. I would open an issue in their repository. `dotnet restore` uses nuget but IDK that it uses any Azure packages (although I could be wrong about that)
