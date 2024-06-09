From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Sun, 09 Jun 2024 08:09:32 +0000
Message-ID: <315574.c2156380326@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2156380326
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly needs to be updated on NixOS? Are we waiting for a new dotnet sdk/runtime version with this fix?

as far as I understand it is the issue with Azure SDK and all affected tools need to update it by themselves.


The only thing NixOS can do as a workaround is:

> As per [Azure/azure-sdk-for-net#44300 (comment)](https://github.com/Azure/azure-sdk-for-net/issues/44300#issuecomment-2145495387), it looks like setting the environment variable `AZURE_TELEMETRY_DISABLED=1` fixes the issue(at least when using the dotnet cli). Might be worth putting that into the deriviation, or patching it with the setting also mentioned in that comment.
