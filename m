From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memos: 0.25.2 -> 0.25.3
Date: Sat, 06 Dec 2025 16:01:12 +0000
Message-ID: <466674.rc2595066058@nixpkgs.nixlore.dev>
In-Reply-To: <466674.rc2594780062@nixpkgs.nixlore.dev>
References: <466674@nixpkgs.nixlore.dev> <466674.rc2594780062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466674#discussion_r2595066058
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -52,7 +52,7 @@ let
>  
>      outputHashMode = "recursive";
>      outputHashAlgo = "sha256";
> -    outputHash = "sha256-j9jBxhDi1COowOh5sDjOuVJdHf2/RSwZ0cQUD/j2jt0=";
> +    outputHash = "sha256-im9eVhsJ7sIxdYPugUP5Gi/ugr4I1c8aa3UzuArOxp8=";

Here is a quick diff
```diff
diff -r result/proto/gen/api/v1/activity_service_grpc.pb.go result-1/proto/gen/api/v1/activity_service_grpc.pb.go
3c3
< // - protoc-gen-go-grpc v1.5.1
---
> // - protoc-gen-go-grpc v1.6.0
83c83
<       return nil, status.Errorf(codes.Unimplemented, "method ListActivities not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListActivities not implemented")
86c86
<       return nil, status.Errorf(codes.Unimplemented, "method GetActivity not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetActivity not implemented")
99c99
<       // If the following call pancis, it indicates UnimplementedActivityServiceServer was
---
>       // If the following call panics, it indicates UnimplementedActivityServiceServer was
diff -r result/proto/gen/api/v1/attachment_service_grpc.pb.go result-1/proto/gen/api/v1/attachment_service_grpc.pb.go
3c3
< // - protoc-gen-go-grpc v1.5.1
---
> // - protoc-gen-go-grpc v1.6.0
145c145
<       return nil, status.Errorf(codes.Unimplemented, "method CreateAttachment not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method CreateAttachment not implemented")
148c148
<       return nil, status.Errorf(codes.Unimplemented, "method ListAttachments not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListAttachments not implemented")
151c151
<       return nil, status.Errorf(codes.Unimplemented, "method GetAttachment not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetAttachment not implemented")
154c154
<       return nil, status.Errorf(codes.Unimplemented, "method GetAttachmentBinary not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetAttachmentBinary not implemented")
157c157
<       return nil, status.Errorf(codes.Unimplemented, "method UpdateAttachment not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpdateAttachment not implemented")
160c160
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteAttachment not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteAttachment not implemented")
173c173
<       // If the following call pancis, it indicates UnimplementedAttachmentServiceServer was
---
>       // If the following call panics, it indicates UnimplementedAttachmentServiceServer was
diff -r result/proto/gen/api/v1/auth_service_grpc.pb.go result-1/proto/gen/api/v1/auth_service_grpc.pb.go
3c3
< // - protoc-gen-go-grpc v1.5.1
---
> // - protoc-gen-go-grpc v1.6.0
105c105
<       return nil, status.Errorf(codes.Unimplemented, "method GetCurrentSession not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetCurrentSession not implemented")
108c108
<       return nil, status.Errorf(codes.Unimplemented, "method CreateSession not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method CreateSession not implemented")
111c111
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteSession not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteSession not implemented")
124c124
<       // If the following call pancis, it indicates UnimplementedAuthServiceServer was
---
>       // If the following call panics, it indicates UnimplementedAuthServiceServer was
diff -r result/proto/gen/api/v1/idp_service_grpc.pb.go result-1/proto/gen/api/v1/idp_service_grpc.pb.go
3c3
< // - protoc-gen-go-grpc v1.5.1
---
> // - protoc-gen-go-grpc v1.6.0
129c129
<       return nil, status.Errorf(codes.Unimplemented, "method ListIdentityProviders not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListIdentityProviders not implemented")
132c132
<       return nil, status.Errorf(codes.Unimplemented, "method GetIdentityProvider not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetIdentityProvider not implemented")
135c135
<       return nil, status.Errorf(codes.Unimplemented, "method CreateIdentityProvider not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method CreateIdentityProvider not implemented")
138c138
<       return nil, status.Errorf(codes.Unimplemented, "method UpdateIdentityProvider not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpdateIdentityProvider not implemented")
141c141
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteIdentityProvider not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteIdentityProvider not implemented")
155c155
<       // If the following call pancis, it indicates UnimplementedIdentityProviderServiceServer was
---
>       // If the following call panics, it indicates UnimplementedIdentityProviderServiceServer was
diff -r result/proto/gen/api/v1/instance_service_grpc.pb.go result-1/proto/gen/api/v1/instance_service_grpc.pb.go
3c3
< // - protoc-gen-go-grpc v1.5.1
---
> // - protoc-gen-go-grpc v1.6.0
98c98
<       return nil, status.Errorf(codes.Unimplemented, "method GetInstanceProfile not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetInstanceProfile not implemented")
101c101
<       return nil, status.Errorf(codes.Unimplemented, "method GetInstanceSetting not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetInstanceSetting not implemented")
104c104
<       return nil, status.Errorf(codes.Unimplemented, "method UpdateInstanceSetting not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpdateInstanceSetting not implemented")
117c117
<       // If the following call pancis, it indicates UnimplementedInstanceServiceServer was
---
>       // If the following call panics, it indicates UnimplementedInstanceServiceServer was
diff -r result/proto/gen/api/v1/memo_service_grpc.pb.go result-1/proto/gen/api/v1/memo_service_grpc.pb.go
3c3
< // - protoc-gen-go-grpc v1.5.1
---
> // - protoc-gen-go-grpc v1.6.0
264c264
<       return nil, status.Errorf(codes.Unimplemented, "method CreateMemo not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method CreateMemo not implemented")
267c267
<       return nil, status.Errorf(codes.Unimplemented, "method ListMemos not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListMemos not implemented")
270c270
<       return nil, status.Errorf(codes.Unimplemented, "method GetMemo not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetMemo not implemented")
273c273
<       return nil, status.Errorf(codes.Unimplemented, "method UpdateMemo not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpdateMemo not implemented")
276c276
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteMemo not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteMemo not implemented")
279c279
<       return nil, status.Errorf(codes.Unimplemented, "method SetMemoAttachments not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method SetMemoAttachments not implemented")
282c282
<       return nil, status.Errorf(codes.Unimplemented, "method ListMemoAttachments not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListMemoAttachments not implemented")
285c285
<       return nil, status.Errorf(codes.Unimplemented, "method SetMemoRelations not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method SetMemoRelations not implemented")
288c288
<       return nil, status.Errorf(codes.Unimplemented, "method ListMemoRelations not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListMemoRelations not implemented")
291c291
<       return nil, status.Errorf(codes.Unimplemented, "method CreateMemoComment not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method CreateMemoComment not implemented")
294c294
<       return nil, status.Errorf(codes.Unimplemented, "method ListMemoComments not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListMemoComments not implemented")
297c297
<       return nil, status.Errorf(codes.Unimplemented, "method ListMemoReactions not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListMemoReactions not implemented")
300c300
<       return nil, status.Errorf(codes.Unimplemented, "method UpsertMemoReaction not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpsertMemoReaction not implemented")
303c303
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteMemoReaction not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteMemoReaction not implemented")
316c316
<       // If the following call pancis, it indicates UnimplementedMemoServiceServer was
---
>       // If the following call panics, it indicates UnimplementedMemoServiceServer was
diff -r result/proto/gen/api/v1/shortcut_service_grpc.pb.go result-1/proto/gen/api/v1/shortcut_service_grpc.pb.go
3c3
< // - protoc-gen-go-grpc v1.5.1
---
> // - protoc-gen-go-grpc v1.6.0
129c129
<       return nil, status.Errorf(codes.Unimplemented, "method ListShortcuts not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListShortcuts not implemented")
132c132
<       return nil, status.Errorf(codes.Unimplemented, "method GetShortcut not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetShortcut not implemented")
135c135
<       return nil, status.Errorf(codes.Unimplemented, "method CreateShortcut not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method CreateShortcut not implemented")
138c138
<       return nil, status.Errorf(codes.Unimplemented, "method UpdateShortcut not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpdateShortcut not implemented")
141c141
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteShortcut not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteShortcut not implemented")
154c154
<       // If the following call pancis, it indicates UnimplementedShortcutServiceServer was
---
>       // If the following call panics, it indicates UnimplementedShortcutServiceServer was
diff -r result/proto/gen/api/v1/user_service_grpc.pb.go result-1/proto/gen/api/v1/user_service_grpc.pb.go
3c3
< // - protoc-gen-go-grpc v1.5.1
---
> // - protoc-gen-go-grpc v1.6.0
406c406
<       return nil, status.Errorf(codes.Unimplemented, "method ListUsers not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListUsers not implemented")
409c409
<       return nil, status.Errorf(codes.Unimplemented, "method GetUser not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetUser not implemented")
412c412
<       return nil, status.Errorf(codes.Unimplemented, "method CreateUser not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method CreateUser not implemented")
415c415
<       return nil, status.Errorf(codes.Unimplemented, "method UpdateUser not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpdateUser not implemented")
418c418
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteUser not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteUser not implemented")
421c421
<       return nil, status.Errorf(codes.Unimplemented, "method GetUserAvatar not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetUserAvatar not implemented")
424c424
<       return nil, status.Errorf(codes.Unimplemented, "method ListAllUserStats not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListAllUserStats not implemented")
427c427
<       return nil, status.Errorf(codes.Unimplemented, "method GetUserStats not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetUserStats not implemented")
430c430
<       return nil, status.Errorf(codes.Unimplemented, "method GetUserSetting not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method GetUserSetting not implemented")
433c433
<       return nil, status.Errorf(codes.Unimplemented, "method UpdateUserSetting not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpdateUserSetting not implemented")
436c436
<       return nil, status.Errorf(codes.Unimplemented, "method ListUserSettings not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListUserSettings not implemented")
439c439
<       return nil, status.Errorf(codes.Unimplemented, "method ListUserAccessTokens not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListUserAccessTokens not implemented")
442c442
<       return nil, status.Errorf(codes.Unimplemented, "method CreateUserAccessToken not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method CreateUserAccessToken not implemented")
445c445
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteUserAccessToken not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteUserAccessToken not implemented")
448c448
<       return nil, status.Errorf(codes.Unimplemented, "method ListUserSessions not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListUserSessions not implemented")
451c451
<       return nil, status.Errorf(codes.Unimplemented, "method RevokeUserSession not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method RevokeUserSession not implemented")
454c454
<       return nil, status.Errorf(codes.Unimplemented, "method ListUserWebhooks not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListUserWebhooks not implemented")
457c457
<       return nil, status.Errorf(codes.Unimplemented, "method CreateUserWebhook not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method CreateUserWebhook not implemented")
460c460
<       return nil, status.Errorf(codes.Unimplemented, "method UpdateUserWebhook not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpdateUserWebhook not implemented")
463c463
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteUserWebhook not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteUserWebhook not implemented")
466c466
<       return nil, status.Errorf(codes.Unimplemented, "method ListUserNotifications not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method ListUserNotifications not implemented")
469c469
<       return nil, status.Errorf(codes.Unimplemented, "method UpdateUserNotification not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method UpdateUserNotification not implemented")
472c472
<       return nil, status.Errorf(codes.Unimplemented, "method DeleteUserNotification not implemented")
---
>       return nil, status.Error(codes.Unimplemented, "method DeleteUserNotification not implemented")
485c485
<       // If the following call pancis, it indicates UnimplementedUserServiceServer was
---
>       // If the following call panics, it indicates UnimplementedUserServiceServer was
```
