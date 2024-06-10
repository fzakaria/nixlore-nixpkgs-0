From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_.NET_Core_tooling_stops_working_due_to_`=C3=B1`_in_release_?= =?utf-8?q?codename_and_lack_of_HTTP_headers_sanitization?=
Date: Mon, 10 Jun 2024 01:26:07 +0000
Message-ID: <315574.c2157012978@nixpkgs.nixlore.dev>
In-Reply-To: <315574@nixpkgs.nixlore.dev>
References: <315574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315574#issuecomment-2157012978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we also need to patch dotnet/dotnet but I didn't fully verify it and it could be that I missed something. Leaving the breadcrumbs here anyway, wo that other people get the chance to verify my initial thought without having to search for the traces first.

- https://github.com/dotnet/dotnet/blob/main/src/runtime/src/libraries/Common/src/Interop/Linux/os-release/Interop.OSReleaseFile.cs#L38
- https://github.com/dotnet/dotnet/blob/main/src/runtime/src/libraries/Common/src/Interop/Linux/os-release/Interop.OSReleaseFile.cs#L17
- https://github.com/dotnet/dotnet/blob/main/src/runtime/src/libraries/System.Private.CoreLib/src/System/Runtime/InteropServices/RuntimeInformation.Unix.cs#L13
- https://github.com/dotnet/dotnet/blob/main/src/nuget-client/src/NuGet.Core/NuGet.Protocol/UserAgentStringBuilder.cs#L93


In the first link PRETTY_NAME gets read and in the last one it is added to some user agent which might be the one that is used to fetch from nugget (I did not verify this further)
