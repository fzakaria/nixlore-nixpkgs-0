From: "edrobertsrayne" <edrobertsrayne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/prowlarr: a custom dataDir is chowned away from the DynamicUser by systemd-tmpfiles, breaking the service while it stays "active"
Date: Fri, 21 Aug 2026 18:56:19 +0000
Message-ID: <549165.c5374014153@nixpkgs.nixlore.dev>
In-Reply-To: <549165@nixpkgs.nixlore.dev>
References: <549165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549165#issuecomment-5374014153
X-GitHub-Login: edrobertsrayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm, I regularly face this issue as well with a non-default `dataDir` which is also not owned by `root`. It might be hard to reproduce, because I feel like it doesn't happen on every `nixos-switch`.
>
>
>
>   My logs
>
> ```
> Aug 21 23:29:36 Prowlarr[10385]: [2026-08-21 23:29:36.8435087] System.Data.SQLite (Log): SQLite error (14): cannot open file at line 45499 of [4d8adfb30e]
> Aug 21 23:29:36 Prowlarr[10385]: [2026-08-21 23:29:36.8435453] System.Data.SQLite (Log): SQLite error (14): os_unix.c:45499: (13) lstat(/var/lib/private/prowlarr/prowlarr.db) -
> Aug 21 23:29:36 Prowlarr[10385]: [2026-08-21 23:29:36.8435550] System.Data.SQLite (Log): SQLite error (14): cannot open file at line 45574 of [4d8adfb30e]
> Aug 21 23:29:36 Prowlarr[10385]: [Error] ProwlarrErrorPipeline: [GET /api/v1/indexer]
> Aug 21 23:29:36 Prowlarr[10385]: [v2.5.2.5491] code = CantOpen (14), message = System.Data.SQLite.SQLiteException (0x87AF03F3): unable to open database file
> Aug 21 23:29:36 Prowlarr[10385]:    at System.Data.SQLite.SQLite3.Open(String strFilename, String vfsName, SQLiteConnectionFlags connectionFlags, SQLiteOpenFlagsEnum openFlags, Int32 maxPoolSize, Boolean usePool)
> Aug 21 23:29:36 Prowlarr[10385]:    at System.Data.SQLite.SQLiteConnection.Open()
> Aug 21 23:29:36 Prowlarr[10385]:    at NzbDrone.Core.Datastore.DbFactory.<>c__DisplayClass9_0.<Create>b__0() in ./NzbDrone.Core/Datastore/DbFactory.cs:line 104
> Aug 21 23:29:36 Prowlarr[10385]:    at NzbDrone.Core.ThingiProvider.ProviderRepository`1.Query(SqlBuilder builder) in ./NzbDrone.Core/ThingiProvider/ProviderRepository.cs:line 46
> Aug 21 23:29:36 Prowlarr[10385]:    at NzbDrone.Core.Datastore.BasicRepository`1.All() in ./NzbDrone.Core/Datastore/BasicRepository.cs:line 112
> Aug 21 23:29:36 Prowlarr[10385]:    at NzbDrone.Core.ThingiProvider.ProviderFactory`2.All() in ./NzbDrone.Core/ThingiProvider/ProviderFactory.cs:line 39
> Aug 21 23:29:36 Prowlarr[10385]:    at NzbDrone.Core.Indexers.IndexerFactory.All() in ./NzbDrone.Core/Indexers/IndexerFactory.cs:line 47
> Aug 21 23:29:36 Prowlarr[10385]:    at Prowlarr.Api.V1.ProviderControllerBase`4.GetAll() in ./Prowlarr.Api.V1/ProviderControllerBase.cs:line 63
> Aug 21 23:29:36 Prowlarr[10385]:    at lambda_method66(Closure, Object, Object[])
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ControllerActionInvoker.InvokeActionMethodAsync()
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ControllerActionInvoker.Next(State& next, Scope& scope, Object& state, Boolean& isCompleted)
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ControllerActionInvoker.InvokeNextActionFilterAsync()
> Aug 21 23:29:36 Prowlarr[10385]: --- End of stack trace from previous location ---
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ControllerActionInvoker.Rethrow(ActionExecutedContextSealed context)
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ControllerActionInvoker.Next(State& next, Scope& scope, Object& state, Boolean& isCompleted)
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ControllerActionInvoker.InvokeInnerFilterAsync()
> Aug 21 23:29:36 Prowlarr[10385]: --- End of stack trace from previous location ---
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeFilterPipelineAsync>g__Awaited|20_0(ResourceInvoker invoker, Task lastTask, State next, Scope scope, Object state, Boolean isCompleted)
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeAsync>g__Awaited|17_0(ResourceInvoker invoker, Task task, IDisposable scope)
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Mvc.Infrastructure.ResourceInvoker.<InvokeAsync>g__Awaited|17_0(ResourceInvoker invoker, Task task, IDisposable scope)
> Aug 21 23:29:36 Prowlarr[10385]:    at Prowlarr.Http.Middleware.BufferingMiddleware.InvokeAsync(HttpContext context) in ./Prowlarr.Http/Middleware/BufferingMiddleware.cs:line 27
> Aug 21 23:29:36 Prowlarr[10385]:    at Prowlarr.Http.Middleware.IfModifiedMiddleware.InvokeAsync(HttpContext context) in ./Prowlarr.Http/Middleware/IfModifiedMiddleware.cs:line 40
> Aug 21 23:29:36 Prowlarr[10385]:    at Prowlarr.Http.Middleware.CacheHeaderMiddleware.InvokeAsync(HttpContext context) in ./Prowlarr.Http/Middleware/CacheHeaderMiddleware.cs:line 32
> Aug 21 23:29:36 Prowlarr[10385]:    at Prowlarr.Http.Middleware.StartingUpMiddleware.InvokeAsync(HttpContext context) in ./Prowlarr.Http/Middleware/StartingUpMiddleware.cs:line 37
> Aug 21 23:29:36 Prowlarr[10385]:    at Prowlarr.Http.Middleware.UrlBaseMiddleware.InvokeAsync(HttpContext context) in ./Prowlarr.Http/Middleware/UrlBaseMiddleware.cs:line 28
> Aug 21 23:29:36 Prowlarr[10385]:    at Prowlarr.Http.Middleware.VersionMiddleware.InvokeAsync(HttpContext context) in ./Prowlarr.Http/Middleware/VersionMiddleware.cs:line 28
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.ResponseCompression.ResponseCompressionMiddleware.InvokeCore(HttpContext context)
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Authorization.AuthorizationMiddleware.Invoke(HttpContext context)
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Authentication.AuthenticationMiddleware.Invoke(HttpContext context)
> Aug 21 23:29:36 Prowlarr[10385]:    at Microsoft.AspNetCore.Diagnostics.ExceptionHandlerMiddlewareImpl.<Invoke>g__Awaited|10_0(ExceptionHandlerMiddlewareImpl middleware, HttpContext context, Task task)
> Aug 21 23:29:37 Prowlarr[10385]: [2026-08-21 23:29:37.3685490] System.Data.SQLite (Log): SQLite error (14): cannot open file at line 45499 of [4d8adfb30e]
> Aug 21 23:29:37 Prowlarr[10385]: [2026-08-21 23:29:37.3686214] System.Data.SQLite (Log): SQLite error (14): os_unix.c:45499: (0) lstat(/var/lib/private/prowlarr/logs.db) -
> Aug 21 23:29:37 Prowlarr[10385]: [2026-08-21 23:29:37.3686343] System.Data.SQLite (Log): SQLite error (14): cannot open file at line 45574 of [4d8adfb30e]
> 
> ```
>
>
>
>
> I'll try to drop the `root` from tmpfiles rule like @edrobertsrayne suggested:
>
> ```nix
>     systemd.tmpfiles.settings."10-prowlarr" = lib.mkForce {
>       ${config.services.prowlarr.dataDir}.d = {
>         user = "-";
>         group = "-";
>         mode = "0700";
>       };
>     };
> ```
>
> Will post an update once I am sure it worked.

Since switching away from attempting a custom dataDir I've had no issues. Beforehand every rebuild broke prowlarr.
