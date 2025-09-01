From: "0qln" <0qln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nuget-to-json: cannot handle custom feeds
Date: Mon, 01 Sep 2025 21:25:51 +0000
Message-ID: <439338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439338
X-GitHub-Login: 0qln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am trying to build a dotnet project that uses nuget packages from an Azure Devops nuget feed.
I am able to restore the packages and build the project using this tool: https://github.com/microsoft/artifacts-credprovider

dotnet restore:
```sh
❯ dotnet restore --configfile .../nuget.config --interactive --packages ./out 
  Determining projects to restore...
  All projects are up-to-date for restore.
```
However, when I try to generate the deps.json file, I get an error:
```sh
❯ nuget-to-json out > deps.json
azure.core 1.0.2 is available at https://api.nuget.org/v3-flatcontainer/azure.core/1.0.2/azure.core.1.0.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
...
system.threading.tasks.extensions.4.5.4.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
couldn't find unicorns.personio 1.0.5099-ci-20250527-145130
jq: parse error: Unfinished JSON term at EOF at line 677, column 0
```
I added printing of the fetch url to see what the `nuget-to-json` is trying to fetch:
```bash
url: https://api.nuget.org/v3-flatcontainer/unicorns.personio/1.0.5099-ci-20250527-145130/unicorns.personio.1.0.5099-ci-20250527-145130.nupkg
couldn't find unicorns.personio 1.0.5099-ci-20250527-145130
```
And apparently the script tries to fetch from api.nuget.org, even though that is not the source of the package:
```bash
❯ cat out/unicorns.personio/1.0.5099-ci-20250527-145130/.nupkg.metadata 
{
  "version": 2,
  "contentHash": "o0uL7nh4h4wi5uGr5v4kCXn6uPpghdHcD8IXFSYEy5AkTuFQc41Bs50DpWEEdaHYRNmrgVXA3hkKslOA9wGNXg==",
  "source": "https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json"
}
```
### Steps to reproduce

1. Create a dotnet project and add a dependency to a custom feed, for instance this is what it looks like for my package:
```
<PackageReference Include="unicorns.Personio" Version="1.0.5099-CI-20250527-145130"/>
```
```
❯ cat .../nuget.config 
<?xml version="1.0" encoding="utf-8"?>
<configuration>
  <packageSources>
    <clear />
    <add key="nuget.org" value="https://api.nuget.org/v3/index.json" />
    <add key="unicornde" value="https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json" />
  </packageSources>
</configuration>
```
2. Follow the packaging instructions for dotnet at https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md
2.1 `$ dotnet restore --packages out`
2.2 `$ nuget-to-json out > deps.json`

### Expected behaviour

nuget-to-json fetches from the correct source

### Screenshots

_No response_

### Relevant log output
```console
Full output of 'nuget-to-json out > deps.json':
azure.core 1.0.2 is available at https://api.nuget.org/v3-flatcontainer/azure.core/1.0.2/azure.core.1.0.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
azure.core 1.35.0 is available at https://api.nuget.org/v3-flatcontainer/azure.core/1.35.0/azure.core.1.35.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
azure.identity 1.10.2 is available at https://api.nuget.org/v3-flatcontainer/azure.identity/1.10.2/azure.identity.1.10.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
azure.security.keyvault.certificates 4.1.0 is available at https://api.nuget.org/v3-flatcontainer/azure.security.keyvault.certificates/4.1.0/azure.security.keyvault.certificates.4.1.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
azure.security.keyvault.secrets 4.1.0 is available at https://api.nuget.org/v3-flatcontainer/azure.security.keyvault.secrets/4.1.0/azure.security.keyvault.secrets.4.1.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.aspnetcore.authentication.jwtbearer 8.0.0-rc.2.23480.2 is available at https://api.nuget.org/v3-flatcontainer/microsoft.aspnetcore.authentication.jwtbearer/8.0.0-rc.2.23480.2/microsoft.aspnetcore.authentication.jwtbearer.8.0.0-rc.2.23480.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.aspnetcore.authentication.openidconnect 8.0.0-rc.2.23480.2 is available at https://api.nuget.org/v3-flatcontainer/microsoft.aspnetcore.authentication.openidconnect/8.0.0-rc.2.23480.2/microsoft.aspnetcore.authentication.openidconnect.8.0.0-rc.2.23480.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.aspnetcore.cryptography.internal 8.0.0-rc.2.23480.2 is available at https://api.nuget.org/v3-flatcontainer/microsoft.aspnetcore.cryptography.internal/8.0.0-rc.2.23480.2/microsoft.aspnetcore.cryptography.internal.8.0.0-rc.2.23480.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.aspnetcore.dataprotection 8.0.0-rc.2.23480.2 is available at https://api.nuget.org/v3-flatcontainer/microsoft.aspnetcore.dataprotection/8.0.0-rc.2.23480.2/microsoft.aspnetcore.dataprotection.8.0.0-rc.2.23480.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.aspnetcore.dataprotection.abstractions 8.0.0-rc.2.23480.2 is available at https://api.nuget.org/v3-flatcontainer/microsoft.aspnetcore.dataprotection.abstractions/8.0.0-rc.2.23480.2/microsoft.aspnetcore.dataprotection.abstractions.8.0.0-rc.2.23480.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.bcl.asyncinterfaces 1.1.1 is available at https://api.nuget.org/v3-flatcontainer/microsoft.bcl.asyncinterfaces/1.1.1/microsoft.bcl.asyncinterfaces.1.1.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.bcl.asyncinterfaces 6.0.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.bcl.asyncinterfaces/6.0.0/microsoft.bcl.asyncinterfaces.6.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.codeanalysis.analyzers 3.3.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.codeanalysis.analyzers/3.3.3/microsoft.codeanalysis.analyzers.3.3.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.caching.abstractions 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.caching.abstractions/8.0.0-rc.2.23479.6/microsoft.extensions.caching.abstractions.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.caching.memory 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.caching.memory/8.0.0-rc.2.23479.6/microsoft.extensions.caching.memory.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.configuration.abstractions 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.configuration.abstractions/8.0.0-rc.2.23479.6/microsoft.extensions.configuration.abstractions.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.configuration.binder 2.1.1 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.configuration.binder/2.1.1/microsoft.extensions.configuration.binder.2.1.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.configuration.binder 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.configuration.binder/8.0.0-rc.2.23479.6/microsoft.extensions.configuration.binder.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.dependencyinjection 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.dependencyinjection/8.0.0-rc.2.23479.6/microsoft.extensions.dependencyinjection.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.dependencyinjection.abstractions 2.1.1 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.dependencyinjection.abstractions/2.1.1/microsoft.extensions.dependencyinjection.abstractions.2.1.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.dependencyinjection.abstractions 3.1.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.dependencyinjection.abstractions/3.1.3/microsoft.extensions.dependencyinjection.abstractions.3.1.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.dependencyinjection.abstractions 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.dependencyinjection.abstractions/8.0.0-rc.2.23479.6/microsoft.extensions.dependencyinjection.abstractions.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.diagnostics.abstractions 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.diagnostics.abstractions/8.0.0-rc.2.23479.6/microsoft.extensions.diagnostics.abstractions.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.fileproviders.abstractions 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.fileproviders.abstractions/8.0.0-rc.2.23479.6/microsoft.extensions.fileproviders.abstractions.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.hosting.abstractions 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.hosting.abstractions/8.0.0-rc.2.23479.6/microsoft.extensions.hosting.abstractions.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.http 3.1.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.http/3.1.3/microsoft.extensions.http.3.1.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.logging 2.1.1 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.logging/2.1.1/microsoft.extensions.logging.2.1.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.logging 3.1.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.logging/3.1.3/microsoft.extensions.logging.3.1.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.logging 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.logging/8.0.0-rc.2.23479.6/microsoft.extensions.logging.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.logging.abstractions 2.1.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.logging.abstractions/2.1.0/microsoft.extensions.logging.abstractions.2.1.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.logging.abstractions 2.1.1 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.logging.abstractions/2.1.1/microsoft.extensions.logging.abstractions.2.1.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.logging.abstractions 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.logging.abstractions/8.0.0-rc.2.23479.6/microsoft.extensions.logging.abstractions.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.options 2.1.1 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.options/2.1.1/microsoft.extensions.options.2.1.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.options 3.1.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.options/3.1.3/microsoft.extensions.options.3.1.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.options 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.options/8.0.0-rc.2.23479.6/microsoft.extensions.options.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.options.configurationextensions 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.options.configurationextensions/8.0.0-rc.2.23479.6/microsoft.extensions.options.configurationextensions.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.primitives 3.1.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.primitives/3.1.3/microsoft.extensions.primitives.3.1.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.extensions.primitives 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/microsoft.extensions.primitives/8.0.0-rc.2.23479.6/microsoft.extensions.primitives.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.abstractions 5.0.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.abstractions/5.0.0/microsoft.identity.abstractions.5.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.client 4.54.1 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.client/4.54.1/microsoft.identity.client.4.54.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.client 4.56.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.client/4.56.0/microsoft.identity.client.4.56.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.client 4.57.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.client/4.57.0/microsoft.identity.client.4.57.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.client.extensions.msal 2.31.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.client.extensions.msal/2.31.0/microsoft.identity.client.extensions.msal.2.31.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.web 2.15.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.web/2.15.3/microsoft.identity.web.2.15.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.web.certificate 2.15.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.web.certificate/2.15.3/microsoft.identity.web.certificate.2.15.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.web.certificateless 2.15.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.web.certificateless/2.15.3/microsoft.identity.web.certificateless.2.15.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.web.diagnostics 2.15.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.web.diagnostics/2.15.3/microsoft.identity.web.diagnostics.2.15.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.web.tokenacquisition 2.15.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.web.tokenacquisition/2.15.3/microsoft.identity.web.tokenacquisition.2.15.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identity.web.tokencache 2.15.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identity.web.tokencache/2.15.3/microsoft.identity.web.tokencache.2.15.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.abstractions 6.22.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.abstractions/6.22.0/microsoft.identitymodel.abstractions.6.22.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.abstractions 7.0.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.abstractions/7.0.3/microsoft.identitymodel.abstractions.7.0.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.jsonwebtokens 6.33.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.jsonwebtokens/6.33.0/microsoft.identitymodel.jsonwebtokens.6.33.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.jsonwebtokens 7.0.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.jsonwebtokens/7.0.3/microsoft.identitymodel.jsonwebtokens.7.0.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.logging 7.0.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.logging/7.0.3/microsoft.identitymodel.logging.7.0.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.loggingextensions 7.0.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.loggingextensions/7.0.3/microsoft.identitymodel.loggingextensions.7.0.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.protocols 7.0.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.protocols/7.0.3/microsoft.identitymodel.protocols.7.0.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.protocols.openidconnect 7.0.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.protocols.openidconnect/7.0.3/microsoft.identitymodel.protocols.openidconnect.7.0.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.tokens 6.33.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.tokens/6.33.0/microsoft.identitymodel.tokens.6.33.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.tokens 7.0.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.tokens/7.0.3/microsoft.identitymodel.tokens.7.0.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.identitymodel.validators 7.0.3 is available at https://api.nuget.org/v3-flatcontainer/microsoft.identitymodel.validators/7.0.3/microsoft.identitymodel.validators.7.0.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.netcore.platforms 2.0.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.netcore.platforms/2.0.0/microsoft.netcore.platforms.2.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.netcore.platforms 2.1.2 is available at https://api.nuget.org/v3-flatcontainer/microsoft.netcore.platforms/2.1.2/microsoft.netcore.platforms.2.1.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.netcore.platforms 3.1.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.netcore.platforms/3.1.0/microsoft.netcore.platforms.3.1.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.netcore.platforms 3.1.4 is available at https://api.nuget.org/v3-flatcontainer/microsoft.netcore.platforms/3.1.4/microsoft.netcore.platforms.3.1.4.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.netcore.platforms 5.0.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.netcore.platforms/5.0.0/microsoft.netcore.platforms.5.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
microsoft.win32.systemevents 4.7.0 is available at https://api.nuget.org/v3-flatcontainer/microsoft.win32.systemevents/4.7.0/microsoft.win32.systemevents.4.7.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
newtonsoft.json 13.0.1 is available at https://api.nuget.org/v3-flatcontainer/newtonsoft.json/13.0.1/newtonsoft.json.13.0.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
portacapena.odoojsonrpcclient 1.0.20 is available at https://api.nuget.org/v3-flatcontainer/portacapena.odoojsonrpcclient/1.0.20/portacapena.odoojsonrpcclient.1.0.20.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.buffers 4.5.0 is available at https://api.nuget.org/v3-flatcontainer/system.buffers/4.5.0/system.buffers.4.5.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.diagnostics.diagnosticsource 4.6.0 is available at https://api.nuget.org/v3-flatcontainer/system.diagnostics.diagnosticsource/4.6.0/system.diagnostics.diagnosticsource.4.6.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.diagnostics.diagnosticsource 6.0.1 is available at https://api.nuget.org/v3-flatcontainer/system.diagnostics.diagnosticsource/6.0.1/system.diagnostics.diagnosticsource.6.0.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.diagnostics.diagnosticsource 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/system.diagnostics.diagnosticsource/8.0.0-rc.2.23479.6/system.diagnostics.diagnosticsource.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.drawing.common 4.7.2 is available at https://api.nuget.org/v3-flatcontainer/system.drawing.common/4.7.2/system.drawing.common.4.7.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.formats.asn1 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/system.formats.asn1/8.0.0-rc.2.23479.6/system.formats.asn1.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.identitymodel.tokens.jwt 7.0.3 is available at https://api.nuget.org/v3-flatcontainer/system.identitymodel.tokens.jwt/7.0.3/system.identitymodel.tokens.jwt.7.0.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.io.filesystem.accesscontrol 5.0.0 is available at https://api.nuget.org/v3-flatcontainer/system.io.filesystem.accesscontrol/5.0.0/system.io.filesystem.accesscontrol.5.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.memory 4.5.3 is available at https://api.nuget.org/v3-flatcontainer/system.memory/4.5.3/system.memory.4.5.3.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.memory 4.5.4 is available at https://api.nuget.org/v3-flatcontainer/system.memory/4.5.4/system.memory.4.5.4.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.memory.data 1.0.2 is available at https://api.nuget.org/v3-flatcontainer/system.memory.data/1.0.2/system.memory.data.1.0.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.numerics.vectors 4.5.0 is available at https://api.nuget.org/v3-flatcontainer/system.numerics.vectors/4.5.0/system.numerics.vectors.4.5.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.reflection.metadata 5.0.0 is available at https://api.nuget.org/v3-flatcontainer/system.reflection.metadata/5.0.0/system.reflection.metadata.5.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.runtime.compilerservices.unsafe 5.0.0 is available at https://api.nuget.org/v3-flatcontainer/system.runtime.compilerservices.unsafe/5.0.0/system.runtime.compilerservices.unsafe.5.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.runtime.compilerservices.unsafe 6.0.0 is available at https://api.nuget.org/v3-flatcontainer/system.runtime.compilerservices.unsafe/6.0.0/system.runtime.compilerservices.unsafe.6.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.security.accesscontrol 5.0.0 is available at https://api.nuget.org/v3-flatcontainer/system.security.accesscontrol/5.0.0/system.security.accesscontrol.5.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.security.cryptography.pkcs 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/system.security.cryptography.pkcs/8.0.0-rc.2.23479.6/system.security.cryptography.pkcs.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.security.cryptography.protecteddata 4.7.0 is available at https://api.nuget.org/v3-flatcontainer/system.security.cryptography.protecteddata/4.7.0/system.security.cryptography.protecteddata.4.7.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.security.cryptography.xml 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/system.security.cryptography.xml/8.0.0-rc.2.23479.6/system.security.cryptography.xml.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.security.principal.windows 4.4.0 is available at https://api.nuget.org/v3-flatcontainer/system.security.principal.windows/4.4.0/system.security.principal.windows.4.4.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.security.principal.windows 5.0.0 is available at https://api.nuget.org/v3-flatcontainer/system.security.principal.windows/5.0.0/system.security.principal.windows.5.0.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.text.encoding 4.3.0 is available at https://api.nuget.org/v3-flatcontainer/system.text.encoding/4.3.0/system.text.encoding.4.3.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.text.encoding.codepages 4.5.1 is available at https://api.nuget.org/v3-flatcontainer/system.text.encoding.codepages/4.5.1/system.text.encoding.codepages.4.5.1.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.text.encodings.web 4.7.2 is available at https://api.nuget.org/v3-flatcontainer/system.text.encodings.web/4.7.2/system.text.encodings.web.4.7.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.text.encodings.web 8.0.0-rc.2.23479.6 is available at https://api.nuget.org/v3-flatcontainer/system.text.encodings.web/8.0.0-rc.2.23479.6/system.text.encodings.web.8.0.0-rc.2.23479.6.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.text.json 4.6.0 is available at https://api.nuget.org/v3-flatcontainer/system.text.json/4.6.0/system.text.json.4.6.0.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.text.json 4.7.2 is available at https://api.nuget.org/v3-flatcontainer/system.text.json/4.7.2/system.text.json.4.7.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.threading.tasks.extensions 4.5.2 is available at https://api.nuget.org/v3-flatcontainer/system.threading.tasks.extensions/4.5.2/system.threading.tasks.extensions.4.5.2.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
system.threading.tasks.extensions 4.5.4 is available at https://api.nuget.org/v3-flatcontainer/system.threading.tasks.extensions/4.5.4/system.threading.tasks.extensions.4.5.4.nupkg, but was restored from https://pkgs.dev.azure.com/unicornde/_packaging/unicornde/nuget/v3/index.json
couldn't find unicorns.personio 1.0.5099-ci-20250527-145130
jq: parse error: Unfinished JSON term at EOF at line 677, column 0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05"`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@NixOS/dotnet

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439338
