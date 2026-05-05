From: "rudesome" <rudesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Tue, 05 May 2026 18:14:29 +0000
Message-ID: <426308.c4381842261@nixpkgs.nixlore.dev>
In-Reply-To: <426308@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#issuecomment-4381842261
X-GitHub-Login: rudesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have updated the package to 4.272.0, process is as following:

1. git clone azure-pipelines-agent
2. run inside the repo the command: `dotnet restore azure-pipelines-agent.sln --source https://api.nuget.org/v3/index.json --source https://pkgs.dev.azure.com/mseng/PipelineTools/_packaging/nugetvssprivate/nuget/v3/index.json --packages out`
3. create the json file out of the nuget packages with: `nuget-to-json out > deps.json`
4. remove the runtime dependencies:
    1. Microsoft.AspNetCore.App.Runtime.linux-x64
    2. Microsoft.NETCore.App.Runtime.linux-x64
